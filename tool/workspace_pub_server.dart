import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:yaml/yaml.dart';

/// A pub server on localhost that also has the workspace packages at the
/// version committed in [repo], and sends every other request to pub.dev.
///
/// Before a release, `dart pub` and pana cannot resolve a package whose
/// `terradart_*` dependency is not on pub.dev at the new version yet. With
/// `PUB_HOSTED_URL` set to [url] they can.
class WorkspacePubServer {
  WorkspacePubServer._(this._server, this.repo, this.packages, this.upstream);

  static Future<WorkspacePubServer> start({
    required String repo,
    required Set<String> packages,
    Uri? upstream,
  }) async {
    final server = WorkspacePubServer._(
      await HttpServer.bind(InternetAddress.loopbackIPv4, 0),
      repo,
      packages,
      upstream ?? Uri.https('pub.dev'),
    );
    server._requests = server._server.listen(
      (request) => unawaited(server._answer(request)),
    );
    return server;
  }

  final HttpServer _server;
  final String repo;
  final Set<String> packages;
  final Uri upstream;
  final HttpClient _client = HttpClient();
  late final StreamSubscription<HttpRequest> _requests;

  Uri get url => Uri.http('localhost:${_server.port}');

  Future<void> close() async {
    await _requests.cancel();
    await _server.close(force: true);
    _client.close(force: true);
  }

  Future<void> _answer(HttpRequest request) async {
    final response = request.response;
    try {
      switch (request.uri.pathSegments) {
        case ['api', 'packages', final package] when packages.contains(package):
          final listing = await _listing(package);
          response.headers.contentType = ContentType(
            'application',
            'vnd.pub.v2+json',
          );
          response.add(utf8.encode(jsonEncode(listing)));
        case ['archives', final package] when packages.contains(package):
          response.add(
            await _git([
              'archive',
              '--format=tar.gz',
              'HEAD:packages/$package',
            ]),
          );
        default:
          await response.redirect(upstream.resolveUri(request.uri));
          return;
      }
    } on Exception catch (e) {
      response.statusCode = HttpStatus.internalServerError;
      response.add(utf8.encode('$e'));
    }
    await response.close();
  }

  Future<Map<String, Object?>> _listing(String package) async {
    final pubspec =
        jsonDecode(
              jsonEncode(
                loadYaml(
                  utf8.decode(
                    await _git(['show', 'HEAD:packages/$package/pubspec.yaml']),
                  ),
                ),
              ),
            )
            as Map<String, Object?>;
    final own = {
      'version': pubspec['version'],
      'pubspec': pubspec,
      'archive_url': '$url/archives/$package',
    };
    return {
      'name': package,
      'latest': own,
      'versions': [
        for (final version in await _publishedVersions(package))
          if (version['version'] != pubspec['version']) version,
        own,
      ],
    };
  }

  Future<List<Map<String, Object?>>> _publishedVersions(String package) async {
    final url = upstream.resolve('/api/packages/$package');
    final response = await (await _client.getUrl(url)).close();
    final body = await utf8.decodeStream(response);
    if (response.statusCode == HttpStatus.notFound) return const [];
    if (response.statusCode != HttpStatus.ok) {
      throw HttpException('HTTP ${response.statusCode}', uri: url);
    }
    final listing = jsonDecode(body) as Map<String, Object?>;
    return (listing['versions'] as List<Object?>).cast();
  }

  Future<List<int>> _git(List<String> args) async {
    final result = await Process.run(
      'git',
      args,
      workingDirectory: repo,
      stdoutEncoding: null,
    );
    if (result.exitCode != 0) {
      throw ProcessException('git', args, '${result.stderr}', result.exitCode);
    }
    return result.stdout as List<int>;
  }
}
