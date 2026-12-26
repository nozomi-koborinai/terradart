// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../opensearch/aws_opensearch_domain.dart' show AwsOpensearchDomain;
import '../opensearch/aws_opensearch_package.dart' show AwsOpensearchPackage;

/// Sensitive field paths for `aws_opensearch_package_association`.
const Set<String> _awsOpensearchPackageAssociationSensitive = <String>{};

/// Factory wrapper for `aws_opensearch_package_association`.
final class AwsOpensearchPackageAssociation extends Resource {
  AwsOpensearchPackageAssociation(
    super.localName, {
    required RefTo<AwsOpensearchDomain> domainName,
    required RefTo<AwsOpensearchPackage> packageId,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'domain_name': domainName.encodeAs('domain_name'),
           'package_id': packageId.encodeAs('id'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_opensearch_package_association';

  @override
  Set<String> get sensitiveFields => _awsOpensearchPackageAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsOpensearchPackageAssociation>`.
  RefTo<AwsOpensearchPackageAssociation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `reference_path` attribute.
  TfRef<String> get referencePath =>
      TfRef.attribute<String>(this, 'reference_path');

  /// Reference to `domain_name` attribute.
  TfRef<String> get domainName => TfRef.attribute<String>(this, 'domain_name');

  /// Reference to `package_id` attribute.
  TfRef<String> get packageId => TfRef.attribute<String>(this, 'package_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
