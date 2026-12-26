// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_outposts_assets`.
const Set<String> _awsOutpostsAssetsSensitive = <String>{};

/// Data Outposts Assets Status Id enum for `status_id_filter`.
extension type const DataOutpostsAssetsStatusIdFilter._(TfArg<String> _)
    implements TfArg<String> {
  DataOutpostsAssetsStatusIdFilter.variable(String name)
    : this._(TfArg.variable(name));
  DataOutpostsAssetsStatusIdFilter.expression(String template)
    : this._(TfArg.expression(template));
  const DataOutpostsAssetsStatusIdFilter.arg(TfArg<String> arg) : this._(arg);
  DataOutpostsAssetsStatusIdFilter.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const active = DataOutpostsAssetsStatusIdFilter._(
    TfArgLiteral('ACTIVE'),
  );
  static const retiring = DataOutpostsAssetsStatusIdFilter._(
    TfArgLiteral('RETIRING'),
  );
  static const isolated = DataOutpostsAssetsStatusIdFilter._(
    TfArgLiteral('ISOLATED'),
  );
  static const installing = DataOutpostsAssetsStatusIdFilter._(
    TfArgLiteral('INSTALLING'),
  );

  static const List<DataOutpostsAssetsStatusIdFilter> values = [
    active,
    retiring,
    isolated,
    installing,
  ];
}

/// Factory wrapper for `aws_outposts_assets`.
final class DataAwsOutpostsAssets extends Data {
  DataAwsOutpostsAssets(
    super.localName, {
    required TfArg<String> arn,
    TfArg<List<String>>? hostIdFilter,
    TfArg<String>? region,
    List<DataOutpostsAssetsStatusIdFilter>? statusIdFilter,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'arn': arn,
           'host_id_filter': ?hostIdFilter,
           'region': ?region,
           'status_id_filter': ?statusIdFilter?.encode(),
         },
       );

  static const String tfType = 'aws_outposts_assets';

  @override
  Set<String> get sensitiveFields => _awsOutpostsAssetsSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `asset_ids` attribute.
  TfRef<List<String>> get assetIds =>
      TfRef.attribute<List<String>>(this, 'asset_ids');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `host_id_filter` attribute.
  TfRef<List<String>> get hostIdFilter =>
      TfRef.attribute<List<String>>(this, 'host_id_filter');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `status_id_filter` attribute.
  TfRef<List<String>> get statusIdFilter =>
      TfRef.attribute<List<String>>(this, 'status_id_filter');
}
