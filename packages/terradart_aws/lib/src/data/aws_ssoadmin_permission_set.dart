// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ssoadmin/aws_ssoadmin_permission_set.dart';

/// Sensitive field paths for `aws_ssoadmin_permission_set`.
const Set<String> _awsSsoadminPermissionSetSensitive = <String>{};

/// Exactly one of `arn`, `name` on `data.aws_ssoadmin_permission_set`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.arn(...)`.
sealed class DataSsoadminPermissionSetLookup {
  const DataSsoadminPermissionSetLookup();

  /// Sets `arn`.
  const factory DataSsoadminPermissionSetLookup.arn(TfArg<String> arn) =
      DataSsoadminPermissionSetLookupArn;

  /// Sets `name`.
  const factory DataSsoadminPermissionSetLookup.name(TfArg<String> name) =
      DataSsoadminPermissionSetLookupName;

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

/// The [DataSsoadminPermissionSetLookup.arn] choice: sets `arn`.
final class DataSsoadminPermissionSetLookupArn
    extends DataSsoadminPermissionSetLookup {
  const DataSsoadminPermissionSetLookupArn(this.arn);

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

/// The [DataSsoadminPermissionSetLookup.name] choice: sets `name`.
final class DataSsoadminPermissionSetLookupName
    extends DataSsoadminPermissionSetLookup {
  const DataSsoadminPermissionSetLookupName(this.name);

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

/// Factory wrapper for `aws_ssoadmin_permission_set`.
final class DataAwsSsoadminPermissionSet extends Data {
  DataAwsSsoadminPermissionSet(
    super.localName, {
    required DataSsoadminPermissionSetLookup lookup,
    required TfArg<String> instanceArn,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...lookup.argMap,
           'instance_arn': instanceArn,
           'region': ?region,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_ssoadmin_permission_set';

  @override
  Set<String> get sensitiveFields => _awsSsoadminPermissionSetSensitive;

  /// A reference to the `aws_ssoadmin_permission_set` this data source reads, for
  /// arguments typed `RefTo<AwsSsoadminPermissionSet>`.
  RefTo<AwsSsoadminPermissionSet> get ref => refAs<AwsSsoadminPermissionSet>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_date` attribute.
  TfRef<String> get createdDate =>
      TfRef.attribute<String>(this, 'created_date');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `relay_state` attribute.
  TfRef<String> get relayState => TfRef.attribute<String>(this, 'relay_state');

  /// Reference to `session_duration` attribute.
  TfRef<String> get sessionDuration =>
      TfRef.attribute<String>(this, 'session_duration');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `instance_arn` attribute.
  TfRef<String> get instanceArn =>
      TfRef.attribute<String>(this, 'instance_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
