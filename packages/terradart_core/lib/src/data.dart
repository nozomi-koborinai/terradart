import 'package:meta/meta.dart';

import 'ref_to.dart';
import 'resource.dart';

/// Base of every user-instantiable Terraform `data` block.
///
/// Parallel to `Resource`. The two share `Stack`-level dedup via
/// `(kind, terraformType, localName)`. `Data` does not accept `lifecycle`
/// (Terraform forbids it on data sources); it does take the `provider`
/// meta-argument, like a resource.
abstract base class Data extends Resource {
  Data(
    super.localName, {
    required super.terraformType,
    required super.argMap,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(lifecycle: null);

  @override
  ResourceKind get kind => ResourceKind.data;

  @override
  String get tfAddress => 'data.$terraformType.$localName';

  /// Builds a typed [RefTo] referencing this data source.
  ///
  /// `@protected`: intended only for generated [Data] subclasses implementing
  /// their `ref` getter (`RefTo<Foo> get ref => refAs<Foo>();`), not for
  /// external callers (who should use the data source's `.ref` getter).
  @protected
  RefTo<R> refAs<R extends Resource>() => RefTo<R>.read(this);
}
