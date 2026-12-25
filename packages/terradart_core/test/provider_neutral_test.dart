import 'dart:io';

import 'package:test/test.dart';

void main() {
  test('declares no wrapper and no provider', () {
    final found = [
      for (final f in Directory('lib').listSync(recursive: true))
        if (f is File && f.path.endsWith('.dart'))
          for (final name in _wrappersAndProviders(f.readAsStringSync()))
            '$name in ${f.uri.path}',
    ];
    expect(
      found,
      ['Data in lib/src/data.dart'],
      reason:
          'terradart_core serves every Terraform provider. A wrapper or a '
          'provider goes in the package of its Terraform provider; a utility '
          'provider gets a small package of its own, like terradart_time.',
    );
  });

  test('depends on nothing that belongs to one Terraform provider', () {
    expect(
      _dependencies(),
      {'meta', 'lints', 'test'},
      reason:
          'A dependency that belongs to one Terraform provider goes in the '
          'package of that provider. Add one that belongs to none to the '
          'set in this test.',
    );
  });
}

/// The declared types with `Resource`, `Data` or `StackProvider` as a direct
/// supertype.
Iterable<String> _wrappersAndProviders(String source) sync* {
  var code = source.replaceAll(RegExp(r'//.*'), '');
  final typeArguments = RegExp('<[^<>]*>');
  while (code.contains(typeArguments)) {
    code = code.replaceAll(typeArguments, '');
  }
  for (final m in RegExp(
    r'^[\w ]*\b(?:class|mixin|enum|extension type(?: const)?) (\w+)([^{;]*)',
    multiLine: true,
  ).allMatches(code)) {
    final supertypes = m
        .group(2)!
        .split(RegExp(r'\b(?:extends|implements|with|on)\b|='))
        .skip(1)
        .join(' ');
    if (RegExp(r'\b(?:Resource|Data|StackProvider)\b').hasMatch(supertypes)) {
      yield m.group(1)!;
    }
  }
}

Set<String> _dependencies() {
  final found = <String>{};
  var section = '';
  for (final line in File('pubspec.yaml').readAsLinesSync()) {
    section = RegExp(r'^\w+').stringMatch(line) ?? section;
    if (section != 'dependencies' && section != 'dev_dependencies') continue;
    final name = RegExp(r'^ {2}(\w+):').firstMatch(line)?.group(1);
    if (name != null) found.add(name);
  }
  return found;
}
