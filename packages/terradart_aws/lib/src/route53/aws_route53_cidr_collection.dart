// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_route53_cidr_collection`.
const Set<String> _awsRoute53CidrCollectionSensitive = <String>{};

/// Factory wrapper for `aws_route53_cidr_collection`.
final class AwsRoute53CidrCollection extends Resource {
  AwsRoute53CidrCollection(
    super.localName, {
    required TfArg<String> name,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {'name': name});

  static const String tfType = 'aws_route53_cidr_collection';

  @override
  Set<String> get sensitiveFields => _awsRoute53CidrCollectionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsRoute53CidrCollection>`.
  RefTo<AwsRoute53CidrCollection> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `version` attribute.
  TfRef<num> get version => TfRef.attribute<num>(this, 'version');
}
