// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../organizations/aws_organizations_organizational_unit.dart'
    show AwsOrganizationsOrganizationalUnit;

/// Sensitive field paths for `aws_controltower_control`.
const Set<String> _awsControltowerControlSensitive = <String>{};

/// Typed helper for the `parameters` block of
/// `aws_controltower_control` (derived from provider schema).
@immutable
final class ControltowerControlParameters {
  const ControltowerControlParameters({required this.key, required this.value});

  final TfArg<String> key;

  final TfArg<String> value;

  @internal
  Map<String, Object?> encode() => {
    'key': key.toTfJson(),
    'value': value.toTfJson(),
  };
}

/// Factory wrapper for `aws_controltower_control`.
final class AwsControltowerControl extends Resource {
  AwsControltowerControl(
    super.localName, {
    required TfArg<String> controlIdentifier,
    TfArg<String>? region,
    required RefTo<AwsOrganizationsOrganizationalUnit> targetIdentifier,
    List<ControltowerControlParameters>? parameters,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'control_identifier': controlIdentifier,
           'region': ?region,
           'target_identifier': targetIdentifier.encodeAs('arn'),
           if (parameters != null)
             'parameters': TfArg.literal([
               for (final e in parameters) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_controltower_control';

  @override
  Set<String> get sensitiveFields => _awsControltowerControlSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsControltowerControl>`.
  RefTo<AwsControltowerControl> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `control_identifier` attribute.
  TfRef<String> get controlIdentifier =>
      TfRef.attribute<String>(this, 'control_identifier');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `target_identifier` attribute.
  TfRef<String> get targetIdentifier =>
      TfRef.attribute<String>(this, 'target_identifier');
}
