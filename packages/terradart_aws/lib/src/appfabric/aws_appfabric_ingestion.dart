// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../appfabric/aws_appfabric_app_bundle.dart' show AwsAppfabricAppBundle;

/// Sensitive field paths for `aws_appfabric_ingestion`.
const Set<String> _awsAppfabricIngestionSensitive = <String>{};

/// Appfabric Ingestion enum for `ingestion_type`.
extension type const AppfabricIngestionType._(TfArg<String> _)
    implements TfArg<String> {
  AppfabricIngestionType.variable(String name) : this._(TfArg.variable(name));
  AppfabricIngestionType.expression(String template)
    : this._(TfArg.expression(template));
  const AppfabricIngestionType.arg(TfArg<String> arg) : this._(arg);

  static const auditlog = AppfabricIngestionType._(TfArgLiteral('auditLog'));

  static const List<AppfabricIngestionType> values = [auditlog];
}

/// Factory wrapper for `aws_appfabric_ingestion`.
final class AwsAppfabricIngestion extends Resource {
  AwsAppfabricIngestion(
    super.localName, {
    required TfArg<String> app,
    required RefTo<AwsAppfabricAppBundle> appBundleArn,
    required AppfabricIngestionType ingestionType,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    required TfArg<String> tenantId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'app': app,
           'app_bundle_arn': appBundleArn.encodeAs('arn'),
           'ingestion_type': ingestionType,
           'region': ?region,
           'tags': ?tags,
           'tenant_id': tenantId,
         },
       );

  static const String tfType = 'aws_appfabric_ingestion';

  @override
  Set<String> get sensitiveFields => _awsAppfabricIngestionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsAppfabricIngestion>`.
  RefTo<AwsAppfabricIngestion> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `app` attribute.
  TfRef<String> get app => TfRef.attribute<String>(this, 'app');

  /// Reference to `app_bundle_arn` attribute.
  TfRef<String> get appBundleArn =>
      TfRef.attribute<String>(this, 'app_bundle_arn');

  /// Reference to `ingestion_type` attribute.
  TfRef<String> get ingestionType =>
      TfRef.attribute<String>(this, 'ingestion_type');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `tenant_id` attribute.
  TfRef<String> get tenantId => TfRef.attribute<String>(this, 'tenant_id');
}
