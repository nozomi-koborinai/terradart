import 'package:terradart_hcl/terradart_hcl.dart';

/// What [value] evaluates to when that takes no Terraform: a splat, a `for`,
/// `values`, `element`, `one`, `concat` or an index over a list or map written
/// out in the source, as an unrolled `count` / `for_each` leaves it.
///
/// Returns a [TupleExpr] of the elements or a [TraversalExpr], and null for
/// anything else, which stays an expression.
Expr? staticReference(Expr value) {
  final inner = switch (value) {
    TemplateExpr(
      parts: [
        TemplateInterpolation(:final expr, stripLeft: false, stripRight: false),
      ],
    ) =>
      expr,
    _ => value,
  };
  if (inner is! RawExpr || _comment.hasMatch(inner.source)) return null;
  return switch (_evaluate(inner.source)) {
    final TupleExpr list => list,
    final TraversalExpr reference => reference,
    _ => null,
  };
}

/// A bracket or a comma in a comment would mislead [_closing] and [_split].
final _comment = RegExp(r'#|//|/\*');

final _call = RegExp(r'^[a-z]+(?=\()');
final _for = RegExp(
  r'^\[\s*for\s+(?:[A-Za-z_][\w-]*\s*,\s*)?([A-Za-z_][\w-]*)\s+in\s',
);
final _attr = RegExp(r'^\.([A-Za-z_][\w-]*)');

Expr? _evaluate(String text) {
  final source = text.trim();
  final parsed = _parse(source);
  if (parsed == null) return null;
  if (parsed is! RawExpr) return parsed;

  final function = _call.stringMatch(source);
  final open = function?.length ?? 0;
  if (!'([{'.contains(source[open])) return null;
  final close = _closing(source, open);
  if (close == null) return null;
  final head = source.substring(0, close + 1);
  final body = source.substring(open + 1, close);
  final Expr? base;
  if (function != null) {
    base = _function(function, _split(body, ','));
  } else if (source[0] == '(') {
    base = _evaluate(body);
  } else if (_for.hasMatch(head)) {
    base = _comprehension(head);
  } else {
    base = switch (_parse(head)) {
      null || RawExpr() => null,
      final literal => literal,
    };
  }
  return base == null ? null : _steps(base, source.substring(close + 1).trim());
}

Expr? _function(String name, List<String> source) {
  final args = [for (final arg in source) _evaluate(arg)];
  return switch ((name, args)) {
    ('values', [final ObjectExpr map]) => _values(map),
    ('one', [TupleExpr(elements: [final only])]) => only,
    (
      'element',
      [TupleExpr(:final elements), LiteralExpr(value: final int index)],
    )
        when index >= 0 && elements.isNotEmpty =>
      elements[index % elements.length],
    ('concat', _) when args.isNotEmpty && args.every((a) => a is TupleExpr) =>
      _tuple([for (final a in args) ...(a! as TupleExpr).elements]),
    _ => null,
  };
}

Expr? _comprehension(String source) {
  final head = _for.firstMatch(source)!;
  final [collection, ...body] = _split(
    source.substring(head.end, source.length - 1),
    ':',
  );
  if (body.length != 1) return null;
  final elements = _elements(_evaluate(collection));
  final result = _parse(body.single);
  if (elements == null ||
      result is! TraversalExpr ||
      result.root != head.group(1)) {
    return null;
  }
  return _each(elements, result.steps);
}

/// [base] after the `[*]`, `.*`, `[0]`, `["a"]` and `.name` of [source].
Expr? _steps(Expr base, String source) {
  if (source.isEmpty) return base;
  if (source.startsWith('[*]')) {
    final steps = _traversalSteps(source.substring(3));
    return steps == null || base is! TupleExpr
        ? null
        : _each(base.elements, steps);
  }
  if (source.startsWith('.*')) {
    if (base is! TupleExpr) return null;
    var rest = source.substring(2);
    final attributes = StringBuffer();
    // After `.*` an index picks from the resulting list, unlike after `[*]`.
    for (
      var m = _attr.firstMatch(rest);
      m != null;
      m = _attr.firstMatch(rest)
    ) {
      attributes.write(m[0]);
      rest = rest.substring(m.end);
    }
    final each = _each(base.elements, _traversalSteps('$attributes')!);
    return each == null ? null : _steps(each, rest);
  }
  final steps = _traversalSteps(source);
  if (steps != null) return _walk(base, steps);

  final String step;
  if (_attr.firstMatch(source) case final attribute?) {
    step = attribute[0]!;
  } else {
    final close = source.startsWith('[') ? _closing(source, 0) : null;
    if (close == null) return null;
    step = source.substring(0, close + 1);
  }
  final next = switch (_traversalSteps(step)) {
    final one? => _walk(base, one),
    null => null,
  };
  return next == null ? null : _steps(next, source.substring(step.length));
}

Expr? _walk(Expr base, List<TraversalStep> steps) {
  if (steps.isEmpty) return base;
  if (base is TraversalExpr) {
    return TraversalExpr(base.root, [...base.steps, ...steps], base.range);
  }
  final next = switch ((base, steps.first)) {
    (TupleExpr(:final elements), IndexStep(:final index))
        when index.value is int =>
      elements.elementAtOrNull(index.value! as int),
    (final ObjectExpr map, AttrStep(:final name)) => map.item(name)?.value,
    (final ObjectExpr map, IndexStep(:final index)) =>
      map.item('${index.value}')?.value,
    _ => null,
  };
  return next == null ? null : _walk(next, steps.sublist(1));
}

TupleExpr? _each(List<Expr> elements, List<TraversalStep> steps) {
  final out = [for (final e in elements) ?_walk(e, steps)];
  return out.length == elements.length ? _tuple(out) : null;
}

List<Expr>? _elements(Expr? collection) => switch (collection) {
  TupleExpr(:final elements) => elements,
  final ObjectExpr map => _values(map)?.elements,
  _ => null,
};

/// The values of [map] in the order Terraform walks a map: by key.
TupleExpr? _values(ObjectExpr map) {
  final keys = {for (final i in map.items) ?i.keyName};
  if (keys.length != map.items.length) return null;
  final items = [...map.items]
    ..sort((a, b) => a.keyName!.compareTo(b.keyName!));
  return _tuple([for (final i in items) i.value]);
}

TupleExpr _tuple(List<Expr> elements) => TupleExpr(elements, SourceRange.none);

Expr? _parse(String source) {
  try {
    return parseHclExpression(source.trim());
  } on HclParseException {
    return null;
  }
}

List<TraversalStep>? _traversalSteps(String source) =>
    switch (_parse('x$source')) {
      TraversalExpr(root: 'x', :final steps) => steps,
      _ => source.isEmpty ? const [] : null,
    };

/// [source] cut at each [separator] outside brackets and strings.
List<String> _split(String source, String separator) {
  final out = <String>[];
  var start = 0;
  for (var i = 0; i < source.length; i++) {
    if ('([{"'.contains(source[i])) {
      i = _closing(source, i) ?? source.length;
    } else if (source[i] == separator) {
      out.add(source.substring(start, i));
      start = i + 1;
    }
  }
  return out..add(source.substring(start));
}

/// The index of what closes the bracket or quote at [open].
int? _closing(String source, int open) {
  final quoted = source[open] == '"';
  for (var i = open + 1; i < source.length; i++) {
    final char = source[i];
    if (quoted) {
      if (char == '"') return i;
      if (char == r'\') {
        i++;
      } else if ((char == r'$' || char == '%') && i + 1 < source.length) {
        if (source[i + 1] == char) {
          i++;
        } else if (source[i + 1] == '{') {
          i = _closing(source, i + 1) ?? source.length;
        }
      }
    } else if ('([{"'.contains(char)) {
      i = _closing(source, i) ?? source.length;
    } else if (')]}'.contains(char)) {
      return i;
    }
  }
  return null;
}
