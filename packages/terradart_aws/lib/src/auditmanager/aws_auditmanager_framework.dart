// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../auditmanager/aws_auditmanager_control.dart'
    show AwsAuditmanagerControl;

/// Sensitive field paths for `aws_auditmanager_framework`.
const Set<String> _awsAuditmanagerFrameworkSensitive = <String>{};

/// Typed helper for the `control_sets` block of
/// `aws_auditmanager_framework` (derived from provider schema).
@immutable
final class AuditmanagerFrameworkControlSets {
  const AuditmanagerFrameworkControlSets({required this.name, this.controls});

  final TfArg<String> name;

  final List<AuditmanagerFrameworkControls>? controls;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    if (controls != null) 'controls': [for (final e in controls!) e.encode()],
  };
}

/// Typed helper for the `control_sets.controls` block of
/// `aws_auditmanager_framework` (derived from provider schema).
@immutable
final class AuditmanagerFrameworkControls {
  const AuditmanagerFrameworkControls({required this.id});

  final RefTo<AwsAuditmanagerControl> id;

  @internal
  Map<String, Object?> encode() => {'id': id.encodeAs('id').toTfJson()};
}

/// Factory wrapper for `aws_auditmanager_framework`.
final class AwsAuditmanagerFramework extends Resource {
  AwsAuditmanagerFramework(
    super.localName, {
    TfArg<String>? complianceType,
    TfArg<String>? description,
    required TfArg<String> name,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    List<AuditmanagerFrameworkControlSets>? controlSets,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'compliance_type': ?complianceType,
           'description': ?description,
           'name': name,
           'region': ?region,
           'tags': ?tags,
           if (controlSets != null)
             'control_sets': TfArg.literal([
               for (final e in controlSets) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_auditmanager_framework';

  @override
  Set<String> get sensitiveFields => _awsAuditmanagerFrameworkSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsAuditmanagerFramework>`.
  RefTo<AwsAuditmanagerFramework> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `framework_type` attribute.
  TfRef<String> get frameworkType =>
      TfRef.attribute<String>(this, 'framework_type');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `compliance_type` attribute.
  TfRef<String> get complianceType =>
      TfRef.attribute<String>(this, 'compliance_type');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
