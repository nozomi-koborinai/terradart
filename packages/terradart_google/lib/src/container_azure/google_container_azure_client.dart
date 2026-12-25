// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `google_container_azure_client`.
const Set<String> _googleContainerAzureClientSensitive = <String>{};

/// Factory wrapper for `google_container_azure_client`.
///
/// GKE on Azure **client** — Azure AD application credentials used by
/// subsequent Azure clusters / node pools.
///
/// **Cost / apply:** No client SKU; exists only to create never_apply
/// [GoogleContainerAzureCluster] stacks that bill GKE Enterprise Multicloud
/// (Azure) SKU `688E-3D16-399E` **$0.00822/h** plus Azure VMs. Needs a real
/// Azure tenant — debt-only. **Never** wire into apply-smoke.
final class GoogleContainerAzureClient extends Resource {
  GoogleContainerAzureClient(
    super.localName, {
    required TfArg<String> name,
    required TfArg<String> location,
    required TfArg<String> applicationId,
    required TfArg<String> tenantId,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'location': location,
           'application_id': applicationId,
           'tenant_id': tenantId,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_container_azure_client';

  @override
  Set<String> get sensitiveFields => _googleContainerAzureClientSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleContainerAzureClient>`.
  RefTo<GoogleContainerAzureClient> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `certificate` attribute.
  TfRef<String> get certificate => TfRef.attribute<String>(this, 'certificate');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `uid` attribute.
  TfRef<String> get uid => TfRef.attribute<String>(this, 'uid');

  /// Reference to `application_id` attribute.
  TfRef<String> get applicationId =>
      TfRef.attribute<String>(this, 'application_id');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `tenant_id` attribute.
  TfRef<String> get tenantId => TfRef.attribute<String>(this, 'tenant_id');
}
