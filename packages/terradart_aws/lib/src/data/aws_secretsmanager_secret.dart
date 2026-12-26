// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../secretsmanager/aws_secretsmanager_secret.dart';

/// Sensitive field paths for `aws_secretsmanager_secret`.
const Set<String> _awsSecretsmanagerSecretSensitive = <String>{};

/// Exactly one of `arn`, `name` on `data.aws_secretsmanager_secret`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.arn(...)`.
sealed class DataSecretsmanagerSecretLookup {
  const DataSecretsmanagerSecretLookup();

  /// Sets `arn`.
  const factory DataSecretsmanagerSecretLookup.arn(TfArg<String> arn) =
      DataSecretsmanagerSecretLookupArn;

  /// Sets `name`.
  const factory DataSecretsmanagerSecretLookup.name(TfArg<String> name) =
      DataSecretsmanagerSecretLookupName;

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

/// The [DataSecretsmanagerSecretLookup.arn] choice: sets `arn`.
final class DataSecretsmanagerSecretLookupArn
    extends DataSecretsmanagerSecretLookup {
  const DataSecretsmanagerSecretLookupArn(this.arn);

  final TfArg<String> arn;

  @internal
  @override
  String get blockKey => 'arn';

  @internal
  @override
  Map<String, Object?> encode() => {'arn': arn.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'arn': arn};
}

/// The [DataSecretsmanagerSecretLookup.name] choice: sets `name`.
final class DataSecretsmanagerSecretLookupName
    extends DataSecretsmanagerSecretLookup {
  const DataSecretsmanagerSecretLookupName(this.name);

  final TfArg<String> name;

  @internal
  @override
  String get blockKey => 'name';

  @internal
  @override
  Map<String, Object?> encode() => {'name': name.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'name': name};
}

/// Factory wrapper for `aws_secretsmanager_secret`.
final class DataAwsSecretsmanagerSecret extends Data {
  DataAwsSecretsmanagerSecret(
    super.localName, {
    required DataSecretsmanagerSecretLookup lookup,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...lookup.argMap, 'region': ?region, 'tags': ?tags},
       );

  static const String tfType = 'aws_secretsmanager_secret';

  @override
  Set<String> get sensitiveFields => _awsSecretsmanagerSecretSensitive;

  /// A reference to the `aws_secretsmanager_secret` this data source reads, for
  /// arguments typed `RefTo<AwsSecretsmanagerSecret>`.
  RefTo<AwsSecretsmanagerSecret> get ref => refAs<AwsSecretsmanagerSecret>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_date` attribute.
  TfRef<String> get createdDate =>
      TfRef.attribute<String>(this, 'created_date');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `kms_key_id` attribute.
  TfRef<String> get kmsKeyId => TfRef.attribute<String>(this, 'kms_key_id');

  /// Reference to `last_changed_date` attribute.
  TfRef<String> get lastChangedDate =>
      TfRef.attribute<String>(this, 'last_changed_date');

  /// Reference to `policy` attribute.
  TfRef<String> get policy => TfRef.attribute<String>(this, 'policy');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
