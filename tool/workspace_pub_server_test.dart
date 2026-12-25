import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:test/test.dart';

import 'workspace_pub_server.dart';

void main() {
  late Directory repo;
  late HttpServer upstream;
  late WorkspacePubServer server;
  late HttpClient client;

  void git(List<String> args) {
    final result = Process.runSync('git', args, workingDirectory: repo.path);
    expect(result.exitCode, 0, reason: '${result.stderr}');
  }

  setUp(() async {
    repo = Directory.systemTemp.createTempSync('workspace_pub_server_test_');
    for (final package in ['terradart_core', 'terradart_new']) {
      File(p.join(repo.path, 'packages', package, 'pubspec.yaml'))
        ..createSync(recursive: true)
        ..writeAsStringSync(
          'name: $package\ndescription: runtime — core\nversion: 0.40.0\n',
        );
    }
    git(['init', '--quiet']);
    git(['add', '.']);
    git([
      ...['-c', 'user.name=t', '-c', 'user.email=t', 'commit', '-qm', 'x'],
    ]);

    upstream = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    upstream.listen((request) {
      final response = request.response;
      if (request.uri.path == '/api/packages/terradart_core') {
        response.write(
          jsonEncode({
            'versions': [
              {'version': '0.39.0'},
              {'version': '0.40.0', 'stale': true},
            ],
          }),
        );
      } else if (request.uri.path == '/api/packages/meta') {
        response.write('meta of pub.dev');
      } else {
        response.statusCode = HttpStatus.notFound;
      }
      response.close();
    });
    server = await WorkspacePubServer.start(
      repo: repo.path,
      packages: {'terradart_core', 'terradart_new', 'terradart_gone'},
      upstream: Uri.http('localhost:${upstream.port}'),
    );
    client = HttpClient();
  });

  tearDown(() async {
    client.close(force: true);
    await server.close();
    await upstream.close(force: true);
    repo.deleteSync(recursive: true);
  });

  Future<HttpClientResponse> get(Uri url) async =>
      (await client.getUrl(url)).close();

  Future<Map<String, Object?>> listing(String package) async {
    final response = await get(server.url.resolve('/api/packages/$package'));
    expect(response.statusCode, HttpStatus.ok);
    return jsonDecode(await utf8.decodeStream(response))
        as Map<String, Object?>;
  }

  test('adds the workspace version to the ones on pub.dev', () async {
    final core = await listing('terradart_core');
    expect(core['latest'], containsPair('version', '0.40.0'));
    expect(core['versions'], [
      {'version': '0.39.0'},
      allOf(
        containsPair('version', '0.40.0'),
        containsPair('pubspec', containsPair('description', 'runtime — core')),
        isNot(contains('stale')),
      ),
    ]);
  });

  test('has a package that pub.dev does not have', () async {
    expect((await listing('terradart_new'))['versions'], hasLength(1));
  });

  test('serves the committed package as its archive', () async {
    File(
      p.join(repo.path, 'packages', 'terradart_new', 'uncommitted'),
    ).writeAsStringSync('x');
    final {'archive_url': String url} =
        (await listing('terradart_new'))['latest'] as Map;
    final response = await get(Uri.parse(url));
    final archive = File(p.join(repo.path, 'new.tar.gz'))
      ..writeAsBytesSync([await for (final chunk in response) ...chunk]);
    final names = Process.runSync('tar', ['-tzf', archive.path]).stdout;
    expect((names as String).trim(), 'pubspec.yaml');
  });

  test('sends every other request to pub.dev', () async {
    final response = await get(server.url.resolve('/api/packages/meta'));
    expect(await utf8.decodeStream(response), 'meta of pub.dev');
  });

  test('answers 500 for a package that the commit does not hold', () async {
    final response = await get(
      server.url.resolve('/api/packages/terradart_gone'),
    );
    expect(response.statusCode, HttpStatus.internalServerError);
    expect(await utf8.decodeStream(response), contains('terradart_gone'));
  });
}
