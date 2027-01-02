import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;

import 'example_synth_env.dart';
import 'sandbox_pub.dart' show ProcessRunner;

/// How running one example's `bin/infra.dart` ended, and how long it took.
typedef ExampleRun = ({ProcessResult result, int durationMs});

const _entryPoint = 'bin/infra.dart';
const _synthOutput = 'tf-out/main.tf.json';

/// Runs `dart run bin/infra.dart` in [dir], in a process of its own.
///
/// Deletes a `tf-out/main.tf.json` an earlier run left, so finding one
/// afterwards means this run wrote it.
Future<ProcessResult> runExampleAlone(
  String dir, {
  String dartExecutable = 'dart',
  Map<String, String> environment = exampleSynthEnvironment,
  ProcessRunner? runProcess,
}) {
  _clearOutput(dir);
  return (runProcess ?? Process.run)(
    dartExecutable,
    const ['run', _entryPoint],
    workingDirectory: dir,
    environment: environment,
  );
}

/// Runs the `main` of `bin/infra.dart` of every directory in [dirs], each
/// with that directory as its working directory.
///
/// Examples that depend on the same heavy package share one generated
/// driver, compiled once to a kernel file in a temporary directory. Drivers
/// run [workers] at a time, the heaviest first.
///
/// A driver reports successes only. An example that fails to compile, throws,
/// calls `exit`, sets a nonzero `exitCode` or writes no output runs again
/// through [runExampleAlone], and that run's result is the one returned.
Future<Map<String, ExampleRun>> runExamples(
  Iterable<String> dirs, {
  String dartExecutable = 'dart',
  Map<String, String> environment = exampleSynthEnvironment,
  ProcessRunner? runProcess,
  int? workers,
}) async {
  final unique = dirs.toSet();
  if (unique.isEmpty) return {};
  final batch = _Batch(dartExecutable, environment, runProcess ?? Process.run);

  final alone = <String>[];
  final byConfig = <_PackageConfig?, List<_Example>>{};
  final configs = <String, _PackageConfig?>{};
  for (final dir in unique) {
    final example = _Example.locate(dir, configs);
    if (example == null) {
      alone.add(dir);
    } else {
      (byConfig[example.config] ??= []).add(example);
    }
  }

  final groups = <({int weight, List<_Example> members})>[];
  for (final MapEntry(key: config, value: examples) in byConfig.entries) {
    int weightOf(String package) => config?.weight(package) ?? 0;
    final grouped = groupByHeaviestPackage({
      for (final e in examples) e: e.dependencies,
    }, weightOf);
    for (final members in grouped) {
      final packages = {for (final e in members) ...e.dependencies};
      var weight = 0;
      for (final package in packages) {
        weight += weightOf(package);
      }
      for (final e in members) {
        weight += e.ownBytes;
      }
      groups.add((weight: weight, members: members));
    }
  }
  groups.sort((a, b) => b.weight.compareTo(a.weight));

  final temp = groups.isEmpty
      ? null
      : Directory.systemTemp.createTempSync('terradart_example_synth_');
  try {
    if (temp != null) batch.workDir = temp.resolveSymbolicLinksSync();
    for (final group in groups) {
      batch.pool.add(() => batch.runGroup(group.members));
    }
    for (final dir in alone) {
      batch.pool.add(() => batch.runAlone(dir));
    }
    await batch.pool.drain(workers ?? Platform.numberOfProcessors);
  } finally {
    temp?.deleteSync(recursive: true);
  }
  return {for (final dir in unique) dir: batch.results[dir]!};
}

/// Groups the keys of [dependencies] by the heaviest package each depends on.
///
/// Light packages that many examples share, such as a core or utility
/// library, then never tie unrelated providers into one driver. Keys that
/// depend on nothing share one group.
List<List<K>> groupByHeaviestPackage<K>(
  Map<K, Set<String>> dependencies,
  int Function(String package) weight,
) {
  final groups = <String?, List<K>>{};
  for (final MapEntry(:key, :value) in dependencies.entries) {
    String? heaviest;
    for (final package in value) {
      if (heaviest != null) {
        final order = weight(package).compareTo(weight(heaviest));
        if (order < 0 || (order == 0 && package.compareTo(heaviest) > 0)) {
          continue;
        }
      }
      heaviest = package;
    }
    (groups[heaviest] ??= []).add(key);
  }
  return groups.values.toList();
}

void _clearOutput(String dir) {
  final out = File('$dir/$_synthOutput');
  if (out.existsSync()) out.deleteSync();
}

/// Runs queued tasks, which may queue more, a few at a time.
final class _Pool {
  final _queue = <Future<void> Function()>[];
  (Object, StackTrace)? _failure;

  void add(Future<void> Function() task) => _queue.add(task);

  /// After a task throws, starts no more and rethrows the first error once
  /// the tasks still running have ended.
  Future<void> drain(int workers) async {
    final running = <Future<void>>{};
    Future<void> guarded(Future<void> Function() task) async {
      try {
        await task();
      } on Object catch (error, stack) {
        _failure ??= (error, stack);
      }
    }

    while (true) {
      while (_failure == null &&
          _queue.isNotEmpty &&
          running.length < (workers < 1 ? 1 : workers)) {
        late final Future<void> task;
        task = guarded(
          _queue.removeAt(0),
        ).whenComplete(() => running.remove(task));
        running.add(task);
      }
      if (running.isEmpty) break;
      await Future.any(running);
    }
    if (_failure case (final error, final stack)) {
      Error.throwWithStackTrace(error, stack);
    }
  }
}

final class _Batch {
  _Batch(this.dart, this.environment, this.run)
    : compiler = _KernelCompiler(dart, run);

  final String dart;
  final Map<String, String> environment;
  final ProcessRunner run;
  final _KernelCompiler compiler;
  final pool = _Pool();
  final results = <String, ExampleRun>{};
  late final String workDir;
  var _drivers = 0;

  Future<void> runAlone(String dir) async {
    final sw = Stopwatch()..start();
    final result = await runExampleAlone(
      dir,
      dartExecutable: dart,
      environment: environment,
      runProcess: run,
    );
    results[dir] = (result: result, durationMs: sw.elapsedMilliseconds);
  }

  void _retryAlone(Iterable<_Example> examples) {
    for (final e in examples) {
      pool.add(() => runAlone(e.dir));
    }
  }

  Future<void> runGroup(List<_Example> group) async {
    final base = p.join(workDir, 'driver${_drivers++}');
    final driver = '$base.dart';
    final kernel = '$base.dill';
    final config = group.first.config?.path;

    var members = group;
    while (true) {
      if (members.isEmpty) return;
      final source = _DriverSource(driver, members);
      File(driver).writeAsStringSync(source.text);
      final failure = await compiler.compile(
        driver,
        kernel,
        packages: config,
        understood: (output) => source.culprits(output).isNotEmpty,
      );
      if (failure == null) break;
      final culprits = source.culprits(failure);
      if (culprits.isNotEmpty) {
        _retryAlone(culprits);
        members = [
          for (final e in members)
            if (!culprits.contains(e)) e,
        ];
      } else if (members.length > 1 && _diagnostic.hasMatch(failure)) {
        // An error no member owns: halve the group to find its owner.
        final half = members.length ~/ 2;
        final rest = members.sublist(half);
        pool.add(() => runGroup(rest));
        members = members.sublist(0, half);
      } else {
        _retryAlone(members);
        return;
      }
    }

    for (final e in members) {
      _clearOutput(e.root);
    }
    final manifest = '$base.json';
    File(
      manifest,
    ).writeAsStringSync(jsonEncode([for (final e in members) e.root]));
    final journal = File('$base.log');

    var next = 0;
    while (next < members.length) {
      if (journal.existsSync()) journal.deleteSync();
      final ran = await run(
        dart,
        [
          if (config != null) '--packages=$config',
          kernel,
          manifest,
          journal.path,
          '$next',
        ],
        workingDirectory: workDir,
        environment: environment,
      );
      final succeeded = <int, int>{};
      int? interrupted;
      if (journal.existsSync()) {
        for (final line in journal.readAsLinesSync()) {
          switch (line.split(' ')) {
            case ['start', final i]:
              interrupted = int.parse(i);
            case ['ok', final i, final ms]:
              succeeded[int.parse(i)] = int.parse(ms);
              interrupted = null;
            case ['fail', _]:
              interrupted = null;
          }
        }
      }
      // A driver that died inside one example, as `exit()` makes it, resumes
      // after that example from the same kernel file.
      final end = interrupted == null ? members.length : interrupted + 1;
      for (var i = next; i < end; i++) {
        if (succeeded[i] case final ms?) {
          results[members[i].dir] = (
            result: ProcessResult(ran.pid, 0, '', ''),
            durationMs: ms,
          );
        } else {
          _retryAlone([members[i]]);
        }
      }
      next = end;
    }
  }
}

/// Compiles a driver to a kernel file.
///
/// `dart <file>` compiles with a front end the VM runs just in time; the SDK
/// also ships that front end compiled ahead of time, which `dart compile
/// kernel` starts. Starting it here as well lets the compile skip old-space
/// garbage collection: the process is short-lived and keeps most of what it
/// allocates, so collecting costs about a third of its CPU time for little
/// memory back. It also compiles against the non-product platform, as
/// `dart run` does.
final class _KernelCompiler {
  _KernelCompiler(this.dart, this.run) : _sdk = _SdkCompiler.find(dart);

  final String dart;
  final ProcessRunner run;
  _SdkCompiler? _sdk;

  /// Returns null on success, or the compiler's output.
  Future<String?> compile(
    String source,
    String kernel, {
    required String? packages,
    required bool Function(String output) understood,
  }) async {
    final workDir = p.dirname(source);
    final common = [
      '--no-link-platform',
      '--no-embed-sources',
      if (packages != null) '--packages=$packages',
    ];
    if (_sdk case final sdk?) {
      final r = await run(sdk.runtime, [
        '--old-gen-growth-space-ratio=100',
        sdk.snapshot,
        '--platform=${sdk.platform}',
        ...common,
        '--output=$kernel',
        source,
      ], workingDirectory: workDir);
      if (r.exitCode == 0) return null;
      final output = '${r.stdout}\n${r.stderr}';
      if (understood(output)) return output;
    }
    // These SDK internals may move; the public command has the last word.
    final r = await run(dart, [
      'compile',
      'kernel',
      ...common,
      '-Ddart.vm.product=false',
      '-o',
      kernel,
      source,
    ], workingDirectory: workDir);
    if (r.exitCode != 0) return '${r.stdout}\n${r.stderr}';
    _sdk = null;
    return null;
  }
}

final class _SdkCompiler {
  const _SdkCompiler(this.runtime, this.snapshot, this.platform);

  final String runtime;
  final String snapshot;
  final String platform;

  static _SdkCompiler? find(String dart) {
    final exe = Platform.isWindows ? '.exe' : '';
    final candidates = p.isAbsolute(dart) || p.split(dart).length > 1
        ? [dart]
        : [
            for (final dir in (Platform.environment['PATH'] ?? '').split(
              Platform.isWindows ? ';' : ':',
            ))
              if (dir.isNotEmpty) p.join(dir, '$dart$exe'),
          ];
    for (final candidate in candidates) {
      final file = File(candidate);
      if (!file.existsSync()) continue;
      final bin = p.dirname(file.resolveSymbolicLinksSync());
      final found = _SdkCompiler(
        p.join(bin, 'dartaotruntime$exe'),
        p.join(bin, 'snapshots', 'gen_kernel_aot.dart.snapshot'),
        p.join(p.dirname(bin), 'lib', '_internal', 'vm_platform.dill'),
      );
      return [
            found.runtime,
            found.snapshot,
            found.platform,
          ].every((f) => File(f).existsSync())
          ? found
          : null;
    }
    return null;
  }
}

final _diagnostic = RegExp(r'^(.+?):(\d+):\d+: Error: ', multiLine: true);

final class _DriverSource {
  _DriverSource(this.path, this.members) {
    final lines = [
      "import 'dart:convert';",
      "import 'dart:io';",
      "import 'dart:isolate';",
    ];
    void owned(_Example e, String line) {
      lines.add(line);
      _owners[lines.length] = e;
    }

    for (final (i, e) in members.indexed) {
      owned(e, "import '${_importUri(e.entry)}' as e$i;");
    }
    lines.add('final List<Function> _entries = [');
    for (final (i, e) in members.indexed) {
      owned(e, '  e$i.main,');
    }
    lines.add('];');
    text = '${lines.join('\n')}\n$_driverRuntime';
  }

  final String path;
  final List<_Example> members;
  final _owners = <int, _Example>{};
  late final String text;

  static String _importUri(String file) =>
      Uri.file(file).toString().replaceAll("'", '%27').replaceAll(r'$', '%24');

  /// The members [output] blames: those owning a file or driver line with an
  /// error or, when there are none, those depending on a package with one.
  Set<_Example> culprits(String output) {
    final direct = <_Example>{};
    final indirect = <_Example>{};
    for (final m in _diagnostic.allMatches(output)) {
      final file = p.canonicalize(p.join(p.dirname(path), m[1]!));
      if (file == p.canonicalize(path)) {
        if (_owners[int.parse(m[2]!)] case final e?) direct.add(e);
        continue;
      }
      for (final e in members) {
        if (p.isWithin(p.canonicalize(e.root), file)) {
          direct.add(e);
        } else if (e.config?.packageOf(file) case final package?
            when e.dependencies.contains(package)) {
          indirect.add(e);
        }
      }
    }
    return direct.isNotEmpty ? direct : indirect;
  }
}

/// Runs each entry point in an isolate of its own and waits for that isolate
/// to end, so pending asynchronous work completes and an uncaught error fails
/// the entry point, as they would in a process of its own. `exitCode` and the
/// working directory belong to the process, so entry points run one by one.
const _driverRuntime = r'''
void _call(int i) {
  final entry = _entries[i];
  if (entry is void Function(List<String>)) {
    entry(<String>[]);
  } else {
    (entry as void Function())();
  }
}

Future<bool> _succeeds(int i, String dir) async {
  Directory.current = dir;
  exitCode = 0;
  final port = ReceivePort();
  var ok = true;
  try {
    await Isolate.spawn(
      _call,
      i,
      onExit: port.sendPort,
      onError: port.sendPort,
      errorsAreFatal: true,
    );
    await for (final message in port) {
      if (message == null) break;
      ok = false;
    }
  } finally {
    port.close();
  }
  return ok && exitCode == 0 && File('tf-out/main.tf.json').existsSync();
}

Future<void> main(List<String> args) async {
  final dirs = (jsonDecode(File(args[0]).readAsStringSync()) as List)
      .cast<String>();
  final journal = File(args[1]).openSync(mode: FileMode.writeOnlyAppend);
  for (var i = int.parse(args[2]); i < dirs.length; i++) {
    journal.writeStringSync('start $i\n');
    final sw = Stopwatch()..start();
    var ok = false;
    try {
      ok = await _succeeds(i, dirs[i]);
    } on Object {
      ok = false;
    }
    journal.writeStringSync(
      ok ? 'ok $i ${sw.elapsedMilliseconds}\n' : 'fail $i\n',
    );
  }
  journal.closeSync();
  exit(0);
}
''';

final class _Example {
  _Example(this.dir, this.root, this.config);

  /// The directory as the caller gave it.
  final String dir;

  /// [dir] made absolute, symbolic links resolved.
  final String root;
  final _PackageConfig? config;

  String get entry => p.join(root, 'bin', 'infra.dart');

  /// Null when [dir] has no entry point or its packages are unresolved,
  /// which `dart run` handles itself.
  static _Example? locate(String dir, Map<String, _PackageConfig?> configs) {
    if (!File('$dir/$_entryPoint').existsSync()) return null;
    final root = Directory(dir).resolveSymbolicLinksSync();
    final isPackage = File(p.join(root, 'pubspec.yaml')).existsSync();
    var inPackage = isPackage;
    for (var at = root; ; at = p.dirname(at)) {
      final path = p.join(at, '.dart_tool', 'package_config.json');
      if (File(path).existsSync()) {
        final config = configs.putIfAbsent(
          path,
          () => _PackageConfig.read(path),
        );
        if (config == null) return null;
        if (isPackage && !config.hasRoot(root)) return null;
        return _Example(dir, root, config);
      }
      inPackage = inPackage || File(p.join(at, 'pubspec.yaml')).existsSync();
      if (p.dirname(at) == at) break;
    }
    return inPackage ? null : _Example(dir, root, null);
  }

  var ownBytes = 0;

  /// Every package outside [root] the entry point reaches.
  late final Set<String> dependencies = _scan();

  Set<String> _scan() {
    final direct = <String>{};
    final seen = <String>{entry};
    final pending = [entry];
    while (pending.isNotEmpty) {
      final file = pending.removeLast();
      final f = File(file);
      if (!f.existsSync()) continue;
      final bytes = f.readAsBytesSync();
      ownBytes += bytes.length;
      for (final m in _directive.allMatches(latin1.decode(bytes))) {
        final uri = m[2]!;
        if (uri.startsWith('dart:')) continue;
        String target;
        if (uri.startsWith('package:')) {
          final slash = uri.indexOf('/');
          if (slash < 0) continue;
          final package = uri.substring('package:'.length, slash);
          final lib = config?.libs[package];
          if (lib == null) continue;
          target = p.normalize(p.join(lib, uri.substring(slash + 1)));
          if (!p.isWithin(root, target)) {
            direct.add(package);
            continue;
          }
        } else {
          target = p.normalize(p.join(p.dirname(file), uri));
          if (!p.isWithin(root, target)) continue;
        }
        if (seen.add(target)) pending.add(target);
      }
    }
    return config?.closure(direct) ?? direct;
  }
}

final _directive = RegExp(
  r'''^[ \t]*(?:import|export|part)\s+(['"])([^'"\n]+)\1''',
  multiLine: true,
);

final class _PackageConfig {
  _PackageConfig(this.path, this._roots, this.libs, this._graph);

  final String path;
  final Set<String> _roots;

  /// Package name to its `lib/` directory.
  final Map<String, String> libs;
  final Map<String, List<String>> _graph;
  final _weights = <String, int>{};

  static _PackageConfig? read(String path) {
    try {
      final base = Uri.file(path);
      final json =
          jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;
      final roots = <String>{};
      final libs = <String, String>{};
      for (final entry
          in (json['packages'] as List<dynamic>).cast<Map<String, dynamic>>()) {
        var rootUri = entry['rootUri'] as String;
        if (!rootUri.endsWith('/')) rootUri = '$rootUri/';
        final root = base.resolve(rootUri);
        final lib = root.resolve(entry['packageUri'] as String? ?? '');
        roots.add(p.normalize(root.toFilePath()));
        libs[entry['name'] as String] = p.normalize(lib.toFilePath());
      }
      final graph = <String, List<String>>{};
      final graphFile = File(p.join(p.dirname(path), 'package_graph.json'));
      if (graphFile.existsSync()) {
        final g =
            jsonDecode(graphFile.readAsStringSync()) as Map<String, dynamic>;
        for (final entry
            in (g['packages'] as List<dynamic>).cast<Map<String, dynamic>>()) {
          graph[entry['name'] as String] = [
            for (final d in entry['dependencies'] as List<dynamic>? ?? [])
              d as String,
          ];
        }
      }
      return _PackageConfig(path, roots, libs, graph);
    } on Object {
      return null;
    }
  }

  bool hasRoot(String root) => _roots.contains(root);

  String? packageOf(String file) {
    for (final MapEntry(key: name, value: lib) in libs.entries) {
      if (p.isWithin(p.canonicalize(lib), file)) return name;
    }
    return null;
  }

  Set<String> closure(Set<String> direct) {
    final all = <String>{};
    final pending = [...direct];
    while (pending.isNotEmpty) {
      final package = pending.removeLast();
      if (all.add(package)) pending.addAll(_graph[package] ?? const []);
    }
    return all;
  }

  /// Bytes of Dart source under [package]'s `lib/`.
  int weight(String package) => _weights.putIfAbsent(package, () {
    final lib = libs[package];
    if (lib == null || !Directory(lib).existsSync()) return 0;
    var bytes = 0;
    for (final f in Directory(
      lib,
    ).listSync(recursive: true, followLinks: false)) {
      if (f is File && f.path.endsWith('.dart')) bytes += f.lengthSync();
    }
    return bytes;
  });
}
