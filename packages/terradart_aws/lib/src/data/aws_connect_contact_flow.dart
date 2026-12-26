// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../connect/aws_connect_contact_flow.dart';
import '../connect/aws_connect_instance.dart' show AwsConnectInstance;

/// Sensitive field paths for `aws_connect_contact_flow`.
const Set<String> _awsConnectContactFlowSensitive = <String>{};

/// Exactly one of `contact_flow_id`, `name` on `data.aws_connect_contact_flow`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.contactFlowId(...)`.
sealed class DataConnectContactFlowLookup {
  const DataConnectContactFlowLookup();

  /// Sets `contact_flow_id`.
  const factory DataConnectContactFlowLookup.contactFlowId(
    TfArg<String> contactFlowId,
  ) = DataConnectContactFlowLookupContactFlowId;

  /// Sets `name`.
  const factory DataConnectContactFlowLookup.name(TfArg<String> name) =
      DataConnectContactFlowLookupName;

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

/// The [DataConnectContactFlowLookup.contactFlowId] choice: sets `contact_flow_id`.
final class DataConnectContactFlowLookupContactFlowId
    extends DataConnectContactFlowLookup {
  const DataConnectContactFlowLookupContactFlowId(this.contactFlowId);

  final TfArg<String> contactFlowId;

  @internal
  @override
  String get blockKey => 'contact_flow_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'contact_flow_id': contactFlowId.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'contact_flow_id': contactFlowId};
}

/// The [DataConnectContactFlowLookup.name] choice: sets `name`.
final class DataConnectContactFlowLookupName
    extends DataConnectContactFlowLookup {
  const DataConnectContactFlowLookupName(this.name);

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

/// Factory wrapper for `aws_connect_contact_flow`.
final class DataAwsConnectContactFlow extends Data {
  DataAwsConnectContactFlow(
    super.localName, {
    required DataConnectContactFlowLookup lookup,
    required RefTo<AwsConnectInstance> instanceId,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    TfArg<String>? type,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...lookup.argMap,
           'instance_id': instanceId.encodeAs('id'),
           'region': ?region,
           'tags': ?tags,
           'type': ?type,
         },
       );

  static const String tfType = 'aws_connect_contact_flow';

  @override
  Set<String> get sensitiveFields => _awsConnectContactFlowSensitive;

  /// A reference to the `aws_connect_contact_flow` this data source reads, for
  /// arguments typed `RefTo<AwsConnectContactFlow>`.
  RefTo<AwsConnectContactFlow> get ref => refAs<AwsConnectContactFlow>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `content` attribute.
  TfRef<String> get content => TfRef.attribute<String>(this, 'content');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `contact_flow_id` attribute.
  TfRef<String> get contactFlowId =>
      TfRef.attribute<String>(this, 'contact_flow_id');

  /// Reference to `instance_id` attribute.
  TfRef<String> get instanceId => TfRef.attribute<String>(this, 'instance_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');
}
