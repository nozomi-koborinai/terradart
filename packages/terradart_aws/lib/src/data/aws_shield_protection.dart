// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../shield/aws_shield_protection.dart';

/// Sensitive field paths for `aws_shield_protection`.
const Set<String> _awsShieldProtectionSensitive = <String>{};

/// Exactly one of `protection_id`, `resource_arn` on `data.aws_shield_protection`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.protectionId(...)`.
sealed class DataShieldProtectionLookup {
  const DataShieldProtectionLookup();

  /// Sets `protection_id`.
  const factory DataShieldProtectionLookup.protectionId(
    TfArg<String> protectionId,
  ) = DataShieldProtectionLookupProtectionId;

  /// Sets `resource_arn`.
  const factory DataShieldProtectionLookup.resourceArn(
    TfArg<String> resourceArn,
  ) = DataShieldProtectionLookupResourceArn;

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

/// The [DataShieldProtectionLookup.protectionId] choice: sets `protection_id`.
final class DataShieldProtectionLookupProtectionId
    extends DataShieldProtectionLookup {
  const DataShieldProtectionLookupProtectionId(this.protectionId);

  final TfArg<String> protectionId;

  @internal
  @override
  String get blockKey => 'protection_id';

  @internal
  @override
  Map<String, Object?> encode() => {'protection_id': protectionId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'protection_id': protectionId};
}

/// The [DataShieldProtectionLookup.resourceArn] choice: sets `resource_arn`.
final class DataShieldProtectionLookupResourceArn
    extends DataShieldProtectionLookup {
  const DataShieldProtectionLookupResourceArn(this.resourceArn);

  final TfArg<String> resourceArn;

  @internal
  @override
  String get blockKey => 'resource_arn';

  @internal
  @override
  Map<String, Object?> encode() => {'resource_arn': resourceArn.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'resource_arn': resourceArn};
}

/// Factory wrapper for `aws_shield_protection`.
final class DataAwsShieldProtection extends Data {
  DataAwsShieldProtection(
    super.localName, {
    required DataShieldProtectionLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {...lookup.argMap});

  static const String tfType = 'aws_shield_protection';

  @override
  Set<String> get sensitiveFields => _awsShieldProtectionSensitive;

  /// A reference to the `aws_shield_protection` this data source reads, for
  /// arguments typed `RefTo<AwsShieldProtection>`.
  RefTo<AwsShieldProtection> get ref => refAs<AwsShieldProtection>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `protection_arn` attribute.
  TfRef<String> get protectionArn =>
      TfRef.attribute<String>(this, 'protection_arn');

  /// Reference to `protection_id` attribute.
  TfRef<String> get protectionId =>
      TfRef.attribute<String>(this, 'protection_id');

  /// Reference to `resource_arn` attribute.
  TfRef<String> get resourceArn =>
      TfRef.attribute<String>(this, 'resource_arn');
}
