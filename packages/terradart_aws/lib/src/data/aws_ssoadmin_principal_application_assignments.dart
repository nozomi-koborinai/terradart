// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_ssoadmin_principal_application_assignments`.
const Set<String> _awsSsoadminPrincipalApplicationAssignmentsSensitive =
    <String>{};

/// Data Ssoadmin Principal Application Assignments Principal enum for `principal_type`.
extension type const DataSsoadminPrincipalApplicationAssignmentsPrincipalType._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataSsoadminPrincipalApplicationAssignmentsPrincipalType.variable(String name)
    : this._(TfArg.variable(name));
  DataSsoadminPrincipalApplicationAssignmentsPrincipalType.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const DataSsoadminPrincipalApplicationAssignmentsPrincipalType.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const user =
      DataSsoadminPrincipalApplicationAssignmentsPrincipalType._(
        TfArgLiteral('USER'),
      );
  static const group =
      DataSsoadminPrincipalApplicationAssignmentsPrincipalType._(
        TfArgLiteral('GROUP'),
      );

  static const List<DataSsoadminPrincipalApplicationAssignmentsPrincipalType>
  values = [user, group];
}

/// Typed helper for the `application_assignments` block of
/// `aws_ssoadmin_principal_application_assignments` (derived from provider schema).
@immutable
final class DataSsoadminPrincipalApplicationAssignments {
  const DataSsoadminPrincipalApplicationAssignments();

  @internal
  Map<String, Object?> encode() => {};
}

/// Factory wrapper for `aws_ssoadmin_principal_application_assignments`.
final class DataAwsSsoadminPrincipalApplicationAssignments extends Data {
  DataAwsSsoadminPrincipalApplicationAssignments(
    super.localName, {
    required TfArg<String> instanceArn,
    required TfArg<String> principalId,
    required DataSsoadminPrincipalApplicationAssignmentsPrincipalType
    principalType,
    TfArg<String>? region,
    List<DataSsoadminPrincipalApplicationAssignments>? applicationAssignments,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'instance_arn': instanceArn,
           'principal_id': principalId,
           'principal_type': principalType,
           'region': ?region,
           if (applicationAssignments != null)
             'application_assignments': TfArg.literal([
               for (final e in applicationAssignments) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_ssoadmin_principal_application_assignments';

  @override
  Set<String> get sensitiveFields =>
      _awsSsoadminPrincipalApplicationAssignmentsSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `instance_arn` attribute.
  TfRef<String> get instanceArn =>
      TfRef.attribute<String>(this, 'instance_arn');

  /// Reference to `principal_id` attribute.
  TfRef<String> get principalId =>
      TfRef.attribute<String>(this, 'principal_id');

  /// Reference to `principal_type` attribute.
  TfRef<String> get principalType =>
      TfRef.attribute<String>(this, 'principal_type');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
