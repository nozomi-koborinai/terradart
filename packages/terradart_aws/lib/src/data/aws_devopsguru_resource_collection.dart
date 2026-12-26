// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../devopsguru/aws_devopsguru_resource_collection.dart';

/// Sensitive field paths for `aws_devopsguru_resource_collection`.
const Set<String> _awsDevopsguruResourceCollectionSensitive = <String>{};

/// Data Devopsguru Resource Collection enum for `type`.
extension type const DataDevopsguruResourceCollectionType._(TfArg<String> _)
    implements TfArg<String> {
  DataDevopsguruResourceCollectionType.variable(String name)
    : this._(TfArg.variable(name));
  DataDevopsguruResourceCollectionType.expression(String template)
    : this._(TfArg.expression(template));
  const DataDevopsguruResourceCollectionType.arg(TfArg<String> arg)
    : this._(arg);

  static const awsCloudFormation = DataDevopsguruResourceCollectionType._(
    TfArgLiteral('AWS_CLOUD_FORMATION'),
  );
  static const awsService = DataDevopsguruResourceCollectionType._(
    TfArgLiteral('AWS_SERVICE'),
  );
  static const awsTags = DataDevopsguruResourceCollectionType._(
    TfArgLiteral('AWS_TAGS'),
  );

  static const List<DataDevopsguruResourceCollectionType> values = [
    awsCloudFormation,
    awsService,
    awsTags,
  ];
}

/// Factory wrapper for `aws_devopsguru_resource_collection`.
final class DataAwsDevopsguruResourceCollection extends Data {
  DataAwsDevopsguruResourceCollection(
    super.localName, {
    TfArg<String>? region,
    required DataDevopsguruResourceCollectionType type,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {'region': ?region, 'type': type});

  static const String tfType = 'aws_devopsguru_resource_collection';

  @override
  Set<String> get sensitiveFields => _awsDevopsguruResourceCollectionSensitive;

  /// A reference to the `aws_devopsguru_resource_collection` this data source reads, for
  /// arguments typed `RefTo<AwsDevopsguruResourceCollection>`.
  RefTo<AwsDevopsguruResourceCollection> get ref =>
      refAs<AwsDevopsguruResourceCollection>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `cloudformation` attribute.
  TfRef<List<Map<String, Object?>>> get cloudformation =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'cloudformation');

  /// Reference to `tags` attribute.
  TfRef<List<Map<String, Object?>>> get tags =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'tags');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');
}
