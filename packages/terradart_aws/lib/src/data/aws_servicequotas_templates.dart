// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_servicequotas_templates`.
const Set<String> _awsServicequotasTemplatesSensitive = <String>{};

/// Exactly one of `aws_region`, `region` on `data.aws_servicequotas_templates`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.awsRegion(...)`.
sealed class DataServicequotasTemplatesRegion {
  const DataServicequotasTemplatesRegion();

  /// Sets `aws_region`.
  const factory DataServicequotasTemplatesRegion.awsRegion(
    TfArg<String> awsRegion,
  ) = DataServicequotasTemplatesAwsRegion;

  /// Sets `region`.
  const factory DataServicequotasTemplatesRegion.region(TfArg<String> region) =
      DataServicequotasTemplatesRegionChoice;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [DataServicequotasTemplatesRegion.awsRegion] choice: sets `aws_region`.
final class DataServicequotasTemplatesAwsRegion
    extends DataServicequotasTemplatesRegion {
  const DataServicequotasTemplatesAwsRegion(this.awsRegion);

  final TfArg<String> awsRegion;

  @internal
  @override
  String get blockKey => 'aws_region';

  @internal
  @override
  Map<String, Object?> encode() => {'aws_region': awsRegion.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'aws_region': awsRegion};
}

/// The [DataServicequotasTemplatesRegion.region] choice: sets `region`.
final class DataServicequotasTemplatesRegionChoice
    extends DataServicequotasTemplatesRegion {
  const DataServicequotasTemplatesRegionChoice(this.region);

  final TfArg<String> region;

  @internal
  @override
  String get blockKey => 'region';

  @internal
  @override
  Map<String, Object?> encode() => {'region': region.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'region': region};
}

/// Factory wrapper for `aws_servicequotas_templates`.
final class DataAwsServicequotasTemplates extends Data {
  DataAwsServicequotasTemplates(
    super.localName, {
    required DataServicequotasTemplatesRegion region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {...region.argMap});

  static const String tfType = 'aws_servicequotas_templates';

  @override
  Set<String> get sensitiveFields => _awsServicequotasTemplatesSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `templates` attribute.
  TfRef<List<Map<String, Object?>>> get templates =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'templates');

  /// Reference to `aws_region` attribute.
  TfRef<String> get awsRegion => TfRef.attribute<String>(this, 'aws_region');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
