// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_organization.dart' show CloudflareOrganization;

/// Sensitive field paths for `cloudflare_organization_profile`.
const Set<String> _cloudflareOrganizationProfileSensitive = <String>{};

/// Factory wrapper for `cloudflare_organization_profile`.
final class CloudflareOrganizationProfile extends Resource {
  CloudflareOrganizationProfile(
    super.localName, {
    TfArg<String>? businessAddress,
    TfArg<String>? businessEmail,
    TfArg<String>? businessName,
    TfArg<String>? businessPhone,
    TfArg<String>? externalMetadata,
    required RefTo<CloudflareOrganization> organizationId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'business_address': ?businessAddress,
           'business_email': ?businessEmail,
           'business_name': ?businessName,
           'business_phone': ?businessPhone,
           'external_metadata': ?externalMetadata,
           'organization_id': organizationId.encodeAs('id'),
         },
       );

  static const String tfType = 'cloudflare_organization_profile';

  @override
  Set<String> get sensitiveFields => _cloudflareOrganizationProfileSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareOrganizationProfile>`.
  RefTo<CloudflareOrganizationProfile> get ref => RefTo.of(this);

  /// Reference to `business_address` attribute.
  TfRef<String> get businessAddress =>
      TfRef.attribute<String>(this, 'business_address');

  /// Reference to `business_email` attribute.
  TfRef<String> get businessEmail =>
      TfRef.attribute<String>(this, 'business_email');

  /// Reference to `business_name` attribute.
  TfRef<String> get businessName =>
      TfRef.attribute<String>(this, 'business_name');

  /// Reference to `business_phone` attribute.
  TfRef<String> get businessPhone =>
      TfRef.attribute<String>(this, 'business_phone');

  /// Reference to `external_metadata` attribute.
  TfRef<String> get externalMetadata =>
      TfRef.attribute<String>(this, 'external_metadata');

  /// Reference to `organization_id` attribute.
  TfRef<String> get organizationId =>
      TfRef.attribute<String>(this, 'organization_id');
}
