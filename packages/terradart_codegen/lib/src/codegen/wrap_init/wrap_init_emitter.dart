import 'wrap_init_draft.dart';
import 'wrap_init_templates.dart';

class WrapInitEmitter {
  const WrapInitEmitter();

  static const Map<String, String> _derivedTodoGates = {
    'curatedDoc': 'deriveClassDoc',
    'extraGetters': 'deriveOutputGetters',
  };

  String emit(WrapInitDraft draft) {
    final derivedGates = {
      for (final axis in draft.axes)
        if (axis is FilledAxis && (axis.value == true || axis.value == 'true'))
          axis.key,
    };
    final axes = [
      for (final axis in draft.axes)
        if (!_isRedundantTodo(axis, derivedGates)) axis,
    ];

    final buf = StringBuffer();

    final date = draft.bannerDate.toIso8601String().substring(0, 10);
    buf.write(wrapInitBannerTemplate.replaceAll('{date}', date));
    if (axes.any((a) => a is TodoAxis)) {
      buf.write(wrapInitTodoReviewBanner);
    }
    buf.writeln();

    for (var i = 0; i < axes.length; i++) {
      final axis = axes[i];
      _emitAxis(buf, axis);
      if (i != axes.length - 1) buf.writeln();
    }

    return buf.toString();
  }

  bool _isRedundantTodo(WrapInitAxis axis, Set<String> derivedGates) {
    if (axis is! TodoAxis || axis.seed != null) return false;
    final gate = _derivedTodoGates[axis.key];
    return gate != null && derivedGates.contains(gate);
  }

  void _emitAxis(StringBuffer buf, WrapInitAxis axis) {
    switch (axis) {
      case FilledAxis(:final key, :final value):
        _emitFilled(buf, key, value);
      case CommentedAxis(:final key, :final value, :final banner):
        if (banner != null) {
          buf.writeln('# $banner');
        }
        _emitCommented(buf, key, value);
      case TodoAxis(
        :final key,
        :final todoMessage,
        :final seed,
        :final skeleton,
      ):
        buf.writeln('# TODO(wrap-init): $todoMessage');
        _emitTodo(buf, key, seed: seed, skeleton: skeleton);
      case BannerOnlyAxis(:final key, :final banner):
        buf.writeln('# $key:');
        buf.writeln('# $banner');
    }
  }

  void _emitFilled(StringBuffer buf, String key, Object value) {
    if (value is String) {
      buf.writeln('$key: $value');
    } else if (value is List<String>) {
      buf.writeln('$key:');
      for (final item in value) {
        buf.writeln('  - $item');
      }
    } else if (value is Map<String, String>) {
      buf.writeln('$key:');
      value.forEach((k, v) {
        buf.writeln('  $k: $v');
      });
    } else {
      throw StateError(
        'WrapInitEmitter: unsupported FilledAxis value type ${value.runtimeType} for key "$key"',
      );
    }
  }

  void _emitCommented(StringBuffer buf, String key, Object value) {
    if (value is List<String>) {
      buf.writeln('# $key:');
      for (final item in value) {
        buf.writeln('#   - $item');
      }
    } else {
      throw StateError(
        'WrapInitEmitter: unsupported CommentedAxis value type ${value.runtimeType} for key "$key"',
      );
    }
  }

  void _emitTodo(
    StringBuffer buf,
    String key, {
    Object? seed,
    Object? skeleton,
  }) {
    if (seed != null && seed is String) {
      buf.writeln('$key: |-');
      for (final line in seed.split('\n')) {
        buf.writeln('  $line');
      }
      return;
    }
    if (skeleton != null && skeleton is List<String>) {
      buf.writeln('# $key: |2');
      for (final line in skeleton) {
        buf.writeln('#     $line');
      }
      return;
    }
    if (skeleton != null && skeleton is Map<String, String>) {
      buf.writeln('# $key:');
      skeleton.forEach((k, v) {
        buf.writeln('#   $k: $v');
      });
      return;
    }
    buf.writeln('# $key:');
  }
}
