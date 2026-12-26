import 'dart:io';

import 'go_eval.dart';

/// How many of one list or set block the provider's validators accept.
/// [unread] names a validator that the scanner cannot read. The limits from
/// the others still hold, because a block has to pass every validator.
typedef BlockLimit = ({bool required, bool single, String? unread});

typedef BlockLimits = Map<String, BlockLimit>;

/// The list and set blocks of the plugin-framework resources in [schemas],
/// `resource_schemas` by type, whose limits [found] does not know: the scan
/// never reached the block, or it cannot read one of its validators. A
/// resource outside [scanned] is unread as a whole.
Map<String, String> unreadBlockLimits(
  Map<String, Map<String, dynamic>> schemas,
  Map<String, BlockLimits> found, {
  required Set<String> scanned,
}) {
  final out = <String, String>{
    for (final type in schemas.keys)
      if (!scanned.contains(type)) type: 'no annotation names the resource',
  };
  for (final MapEntry(key: type, value: limits) in found.entries) {
    void walk(Map<String, dynamic> block, String path) {
      final types = block['block_types'] as Map<String, dynamic>? ?? const {};
      for (final MapEntry(key: name, value: body as Map<String, dynamic>)
          in types.entries) {
        final at = path.isEmpty ? name : '$path.$name';
        if (const {'list', 'set'}.contains(body['nesting_mode'])) {
          final limit = limits[at];
          final reason = limit == null
              ? 'the scan has no such block'
              : limit.unread;
          if (reason != null) out['$type $at'] = reason;
        }
        walk(body['block'] as Map<String, dynamic>, at);
      }
    }

    if (schemas[type] case final block?) walk(block, '');
  }
  return out;
}

/// Reads the size validators of the plugin-framework blocks by running the Go
/// code that builds each schema.
final class AwsBlockLimits {
  AwsBlockLimits(Directory root, this.module)
    : _eval = GoEval(
        root,
        module,
        packages: const {'internal/service/', 'names'},
        skipFields: _unusedFields,
      );

  final String module;
  final GoEval _eval;

  static const _unusedFields = {
    'CustomType',
    'Default',
    'DeprecationMessage',
    'Description',
    'ElementType',
    'MarkdownDescription',
    'PlanModifiers',
  };

  /// The list and set blocks, by dotted path, of the resource or data source
  /// that [constructor] of `internal/service/[service]` builds.
  BlockLimits read(String service, String constructor) {
    final pkg = _eval.package('$module/internal/service/$service');
    final built = pkg == null
        ? GoUnknown('no package $service')
        : _eval.call(pkg, constructor);
    if (pkg == null || built is! GoStruct) {
      return {'': _unread('$constructor builds no struct: ${_reason(built)}')};
    }
    final out = <String, BlockLimit>{};
    _walk(_eval.schemaOf(pkg, built.type), '', out);
    return out;
  }

  void _walk(Object? node, String path, BlockLimits out) {
    if (node is! GoStruct) {
      out[path] = _unread(_reason(node));
      return;
    }
    final blocks = node.fields['Blocks'];
    if (blocks == null) return;
    if (blocks is! Map<Object?, Object?>) {
      out[path] = _unread('its Blocks: ${_reason(blocks)}');
      return;
    }
    for (final MapEntry(:key, value: block) in blocks.entries) {
      if (key is! String) {
        out[path] = _unread('a block name: ${_reason(key)}');
        continue;
      }
      final at = path.isEmpty ? key : '$path.$key';
      switch (block) {
        case GoCall(name: 'timeouts.Block' || 'timeouts.BlockAll'):
          continue;
        case GoStruct(:final type, :final fields)
            when type.endsWith('.ListNestedBlock') ||
                type.endsWith('.SetNestedBlock'):
          out[at] = _limit(fields['Validators']);
          _walk(fields['NestedObject'] ?? GoStruct('', {}), at, out);
        case GoStruct(:final type) when type.endsWith('.SingleNestedBlock'):
          _walk(block, at, out);
        default:
          out[at] = _unread(_reason(block));
      }
    }
  }

  BlockLimit _limit(Object? validators) {
    if (validators == null) {
      return (required: false, single: false, unread: null);
    }
    if (validators is! List<Object?>) return _unread(_reason(validators));
    var required = false;
    var single = false;
    String? unread;
    for (final v in validators) {
      if (v is! GoCall) {
        unread = 'a validator: ${_reason(v)}';
        continue;
      }
      final name = v.name.split('.').last;
      switch (name) {
        case 'IsRequired':
          required = true;
        case 'SizeAtMost' || 'SizeBetween':
          final max = v.args.lastOrNull;
          if (max is int) {
            single = single || max <= 1;
          } else {
            unread = '${v.name}: ${_reason(max)}';
          }
        case 'All':
          final inner = _limit(v.args);
          required = required || inner.required;
          single = single || inner.single;
          unread ??= inner.unread;
        default:
          if (!_withoutLimit.contains(name)) unread = v.name;
      }
    }
    return (required: required, single: single, unread: unread);
  }

  /// The list and set validators that limit no count. `SizeAtLeast` skips a
  /// block that is absent, so it does not make one required.
  static const _withoutLimit = {
    'AlsoRequires',
    'AtLeastOneOf',
    'ConflictsWith',
    'ExactlyOneOf',
    'NoNullValues',
    'SizeAtLeast',
    'UniqueValues',
  };

  static BlockLimit _unread(String reason) =>
      (required: false, single: false, unread: reason);

  static String _reason(Object? v) => switch (v) {
    GoUnknown(:final reason) => reason,
    GoCall(:final name) => 'the call $name',
    GoStruct(:final type) => 'the struct $type',
    _ => 'the value $v',
  };
}
