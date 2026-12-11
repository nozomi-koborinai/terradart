import 'dart:convert';
import 'dart:io';

import 'package:terradart_core/terradart_core.dart';

/// Minimal example: empty Stack synth.
final class EmptyStack extends Stack {
  EmptyStack() : super(providers: const []);
}

void main() {
  final result = EmptyStack().synth();
  stdout.writeln(const JsonEncoder.withIndent('  ').convert(result.tfJson));
}
