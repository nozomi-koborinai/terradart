// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../accountaccess/aws_accountaccess_application.dart';

/// Sensitive field paths for `aws_accountaccess_application`.
const Set<String> _awsAccountaccessApplicationSensitive = <String>{};

/// Exactly one of `arn`, `identity_center_instance_arn` on `data.aws_accountaccess_application`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.arn(...)`.
sealed class DataAccountaccessApplicationLookup {
  const DataAccountaccessApplicationLookup();

  /// Sets `arn`.
  const factory DataAccountaccessApplicationLookup.arn(TfArg<String> arn) =
      DataAccountaccessApplicationLookupArn;

  /// Sets `identity_center_instance_arn`.
  const factory DataAccountaccessApplicationLookup.identityCenterInstanceArn(
    TfArg<String> identityCenterInstanceArn,
  ) = DataAccountaccessApplicationLookupIdentityCenterInstanceArn;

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

/// The [DataAccountaccessApplicationLookup.arn] choice: sets `arn`.
final class DataAccountaccessApplicationLookupArn
    extends DataAccountaccessApplicationLookup {
  const DataAccountaccessApplicationLookupArn(this.arn);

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

/// The [DataAccountaccessApplicationLookup.identityCenterInstanceArn] choice: sets `identity_center_instance_arn`.
final class DataAccountaccessApplicationLookupIdentityCenterInstanceArn
    extends DataAccountaccessApplicationLookup {
  const DataAccountaccessApplicationLookupIdentityCenterInstanceArn(
    this.identityCenterInstanceArn,
  );

  final TfArg<String> identityCenterInstanceArn;

  @internal
  @override
  String get blockKey => 'identity_center_instance_arn';

  @internal
  @override
  Map<String, Object?> encode() => {
    'identity_center_instance_arn': identityCenterInstanceArn.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'identity_center_instance_arn': identityCenterInstanceArn,
  };
}

/// Factory wrapper for `aws_accountaccess_application`.
final class DataAwsAccountaccessApplication extends Data {
  DataAwsAccountaccessApplication(
    super.localName, {
    required DataAccountaccessApplicationLookup lookup,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...lookup.argMap, 'region': ?region},
       );

  static const String tfType = 'aws_accountaccess_application';

  @override
  Set<String> get sensitiveFields => _awsAccountaccessApplicationSensitive;

  /// A reference to the `aws_accountaccess_application` this data source reads, for
  /// arguments typed `RefTo<AwsAccountaccessApplication>`.
  RefTo<AwsAccountaccessApplication> get ref =>
      refAs<AwsAccountaccessApplication>();

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `identity_source` attribute.
  TfRef<List<Map<String, Object?>>> get identitySource =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'identity_source');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `tenant_id` attribute.
  TfRef<String> get tenantId => TfRef.attribute<String>(this, 'tenant_id');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `identity_center_instance_arn` attribute.
  TfRef<String> get identityCenterInstanceArn =>
      TfRef.attribute<String>(this, 'identity_center_instance_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
