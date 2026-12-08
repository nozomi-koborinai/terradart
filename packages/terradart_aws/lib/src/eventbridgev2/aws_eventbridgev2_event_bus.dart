// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_eventbridgev2_event_bus`.
const Set<String> _awsEventbridgev2EventBusSensitive = <String>{};

/// Factory wrapper for `aws_eventbridgev2_event_bus`.
final class AwsEventbridgev2EventBus extends Resource {
  static const String tfType = 'aws_eventbridgev2_event_bus';

  AwsEventbridgev2EventBus(
    super.localName, {
    TfArg<String>? description,
    TfArg<Map<String, Object?>>? encryptionConfiguration,
    required TfArg<String> name,
    TfArg<String>? region,
    TfArg<Map<String, Object?>>? storageConfiguration,
    TfArg<Map<String, String>>? tags,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'encryption_configuration': ?encryptionConfiguration,
           'name': name,
           'region': ?region,
           'storage_configuration': ?storageConfiguration,
           'tags': ?tags,
         },
       );

  @override
  Set<String> get sensitiveFields => _awsEventbridgev2EventBusSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsEventbridgev2EventBus>`.
  RefTo<AwsEventbridgev2EventBus> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `creation_time` attribute.
  TfRef<String> get creationTime =>
      TfRef.attribute<String>(this, 'creation_time');

  /// Reference to `last_modified_time` attribute.
  TfRef<String> get lastModifiedTime =>
      TfRef.attribute<String>(this, 'last_modified_time');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `state_reason` attribute.
  TfRef<String> get stateReason =>
      TfRef.attribute<String>(this, 'state_reason');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `encryption_configuration` attribute.
  TfRef<Map<String, Object?>> get encryptionConfiguration =>
      TfRef.attribute<Map<String, Object?>>(this, 'encryption_configuration');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `storage_configuration` attribute.
  TfRef<Map<String, Object?>> get storageConfiguration =>
      TfRef.attribute<Map<String, Object?>>(this, 'storage_configuration');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
