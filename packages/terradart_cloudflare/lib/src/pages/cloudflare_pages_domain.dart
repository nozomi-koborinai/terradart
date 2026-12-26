// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../pages/cloudflare_pages_project.dart' show CloudflarePagesProject;

/// Sensitive field paths for `cloudflare_pages_domain`.
const Set<String> _cloudflarePagesDomainSensitive = <String>{};

/// Factory wrapper for `cloudflare_pages_domain`.
///
/// Accepted Permissions
///
/// - `Pages Metadata Read` - `Pages Read` - `Pages Write`
final class CloudflarePagesDomain extends Resource {
  CloudflarePagesDomain(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required TfArg<String> name,
    required RefTo<CloudflarePagesProject> projectName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'name': name,
           'project_name': projectName.encodeAs('name'),
         },
       );

  static const String tfType = 'cloudflare_pages_domain';

  @override
  Set<String> get sensitiveFields => _cloudflarePagesDomainSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflarePagesDomain>`.
  RefTo<CloudflarePagesDomain> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `certificate_authority` attribute.
  TfRef<String> get certificateAuthority =>
      TfRef.attribute<String>(this, 'certificate_authority');

  /// Reference to `created_on` attribute.
  TfRef<String> get createdOn => TfRef.attribute<String>(this, 'created_on');

  /// Reference to `domain_id` attribute.
  TfRef<String> get domainId => TfRef.attribute<String>(this, 'domain_id');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `zone_tag` attribute.
  TfRef<String> get zoneTag => TfRef.attribute<String>(this, 'zone_tag');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `project_name` attribute.
  TfRef<String> get projectName =>
      TfRef.attribute<String>(this, 'project_name');
}
