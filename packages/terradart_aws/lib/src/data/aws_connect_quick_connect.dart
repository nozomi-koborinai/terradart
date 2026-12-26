// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../connect/aws_connect_instance.dart' show AwsConnectInstance;
import '../connect/aws_connect_quick_connect.dart';

/// Sensitive field paths for `aws_connect_quick_connect`.
const Set<String> _awsConnectQuickConnectSensitive = <String>{};

/// Exactly one of `name`, `quick_connect_id` on `data.aws_connect_quick_connect`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.name(...)`.
sealed class DataConnectQuickConnectLookup {
  const DataConnectQuickConnectLookup();

  /// Sets `name`.
  const factory DataConnectQuickConnectLookup.name(TfArg<String> name) =
      DataConnectQuickConnectLookupName;

  /// Sets `quick_connect_id`.
  const factory DataConnectQuickConnectLookup.quickConnectId(
    TfArg<String> quickConnectId,
  ) = DataConnectQuickConnectLookupQuickConnectId;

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

/// The [DataConnectQuickConnectLookup.name] choice: sets `name`.
final class DataConnectQuickConnectLookupName
    extends DataConnectQuickConnectLookup {
  const DataConnectQuickConnectLookupName(this.name);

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

/// The [DataConnectQuickConnectLookup.quickConnectId] choice: sets `quick_connect_id`.
final class DataConnectQuickConnectLookupQuickConnectId
    extends DataConnectQuickConnectLookup {
  const DataConnectQuickConnectLookupQuickConnectId(this.quickConnectId);

  final TfArg<String> quickConnectId;

  @internal
  @override
  String get blockKey => 'quick_connect_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'quick_connect_id': quickConnectId.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'quick_connect_id': quickConnectId,
  };
}

/// Factory wrapper for `aws_connect_quick_connect`.
final class DataAwsConnectQuickConnect extends Data {
  DataAwsConnectQuickConnect(
    super.localName, {
    required RefTo<AwsConnectInstance> instanceId,
    required DataConnectQuickConnectLookup lookup,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'instance_id': instanceId.encodeAs('id'),
           ...lookup.argMap,
           'region': ?region,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_connect_quick_connect';

  @override
  Set<String> get sensitiveFields => _awsConnectQuickConnectSensitive;

  /// A reference to the `aws_connect_quick_connect` this data source reads, for
  /// arguments typed `RefTo<AwsConnectQuickConnect>`.
  RefTo<AwsConnectQuickConnect> get ref => refAs<AwsConnectQuickConnect>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `quick_connect_config` attribute.
  TfRef<List<Map<String, Object?>>> get quickConnectConfig =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'quick_connect_config');

  /// Reference to `instance_id` attribute.
  TfRef<String> get instanceId => TfRef.attribute<String>(this, 'instance_id');

  /// Reference to `quick_connect_id` attribute.
  TfRef<String> get quickConnectId =>
      TfRef.attribute<String>(this, 'quick_connect_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
