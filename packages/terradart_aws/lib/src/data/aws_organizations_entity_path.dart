// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../organizations/aws_organizations_organizational_unit.dart'
    show AwsOrganizationsOrganizationalUnit;

/// Sensitive field paths for `aws_organizations_entity_path`.
const Set<String> _awsOrganizationsEntityPathSensitive = <String>{};

/// Factory wrapper for `aws_organizations_entity_path`.
final class DataAwsOrganizationsEntityPath extends Data {
  DataAwsOrganizationsEntityPath(
    super.localName, {
    required RefTo<AwsOrganizationsOrganizationalUnit> entityId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'entity_id': entityId.encodeAs('id')},
       );

  static const String tfType = 'aws_organizations_entity_path';

  @override
  Set<String> get sensitiveFields => _awsOrganizationsEntityPathSensitive;

  /// Reference to `entity_path` attribute.
  TfRef<String> get entityPath => TfRef.attribute<String>(this, 'entity_path');

  /// Reference to `entity_id` attribute.
  TfRef<String> get entityId => TfRef.attribute<String>(this, 'entity_id');
}
