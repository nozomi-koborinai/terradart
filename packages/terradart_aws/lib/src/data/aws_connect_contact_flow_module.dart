// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../connect/aws_connect_contact_flow_module.dart';
import '../connect/aws_connect_instance.dart' show AwsConnectInstance;

/// Sensitive field paths for `aws_connect_contact_flow_module`.
const Set<String> _awsConnectContactFlowModuleSensitive = <String>{};

/// Exactly one of `contact_flow_module_id`, `name` on `data.aws_connect_contact_flow_module`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.contactFlowModuleId(...)`.
sealed class DataConnectContactFlowModuleLookup {
  const DataConnectContactFlowModuleLookup();

  /// Sets `contact_flow_module_id`.
  const factory DataConnectContactFlowModuleLookup.contactFlowModuleId(
    TfArg<String> contactFlowModuleId,
  ) = DataConnectContactFlowModuleLookupContactFlowModuleId;

  /// Sets `name`.
  const factory DataConnectContactFlowModuleLookup.name(TfArg<String> name) =
      DataConnectContactFlowModuleLookupName;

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

/// The [DataConnectContactFlowModuleLookup.contactFlowModuleId] choice: sets `contact_flow_module_id`.
final class DataConnectContactFlowModuleLookupContactFlowModuleId
    extends DataConnectContactFlowModuleLookup {
  const DataConnectContactFlowModuleLookupContactFlowModuleId(
    this.contactFlowModuleId,
  );

  final TfArg<String> contactFlowModuleId;

  @internal
  @override
  String get blockKey => 'contact_flow_module_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'contact_flow_module_id': contactFlowModuleId.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'contact_flow_module_id': contactFlowModuleId,
  };
}

/// The [DataConnectContactFlowModuleLookup.name] choice: sets `name`.
final class DataConnectContactFlowModuleLookupName
    extends DataConnectContactFlowModuleLookup {
  const DataConnectContactFlowModuleLookupName(this.name);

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

/// Factory wrapper for `aws_connect_contact_flow_module`.
final class DataAwsConnectContactFlowModule extends Data {
  DataAwsConnectContactFlowModule(
    super.localName, {
    required DataConnectContactFlowModuleLookup lookup,
    required RefTo<AwsConnectInstance> instanceId,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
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
         },
       );

  static const String tfType = 'aws_connect_contact_flow_module';

  @override
  Set<String> get sensitiveFields => _awsConnectContactFlowModuleSensitive;

  /// A reference to the `aws_connect_contact_flow_module` this data source reads, for
  /// arguments typed `RefTo<AwsConnectContactFlowModule>`.
  RefTo<AwsConnectContactFlowModule> get ref =>
      refAs<AwsConnectContactFlowModule>();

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

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `contact_flow_module_id` attribute.
  TfRef<String> get contactFlowModuleId =>
      TfRef.attribute<String>(this, 'contact_flow_module_id');

  /// Reference to `instance_id` attribute.
  TfRef<String> get instanceId => TfRef.attribute<String>(this, 'instance_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
