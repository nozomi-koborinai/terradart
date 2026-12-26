// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../iam/aws_iam_role.dart' show AwsIamRole;

/// Sensitive field paths for `aws_ssm_activation`.
const Set<String> _awsSsmActivationSensitive = <String>{};

/// Factory wrapper for `aws_ssm_activation`.
final class AwsSsmActivation extends Resource {
  AwsSsmActivation(
    super.localName, {
    TfArg<String>? description,
    TfArg<String>? expirationDate,
    required RefTo<AwsIamRole> iamRole,
    TfArg<String>? name,
    TfArg<String>? region,
    TfArg<num>? registrationLimit,
    TfArg<Map<String, String>>? tags,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'expiration_date': ?expirationDate,
           'iam_role': iamRole.encodeAs('name'),
           'name': ?name,
           'region': ?region,
           'registration_limit': ?registrationLimit,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_ssm_activation';

  @override
  Set<String> get sensitiveFields => _awsSsmActivationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsSsmActivation>`.
  RefTo<AwsSsmActivation> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `activation_code` attribute.
  TfRef<String> get activationCode =>
      TfRef.attribute<String>(this, 'activation_code');

  /// Reference to `expired` attribute.
  TfRef<bool> get expired => TfRef.attribute<bool>(this, 'expired');

  /// Reference to `registration_count` attribute.
  TfRef<num> get registrationCount =>
      TfRef.attribute<num>(this, 'registration_count');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `expiration_date` attribute.
  TfRef<String> get expirationDate =>
      TfRef.attribute<String>(this, 'expiration_date');

  /// Reference to `iam_role` attribute.
  TfRef<String> get iamRole => TfRef.attribute<String>(this, 'iam_role');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `registration_limit` attribute.
  TfRef<num> get registrationLimit =>
      TfRef.attribute<num>(this, 'registration_limit');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
