// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';

import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_security_txt`.
const Set<String> _cloudflareSecurityTxtSensitive = <String>{};

/// Factory wrapper for `cloudflare_security_txt`.
///
/// Accepted Permissions
///
/// - `Zone Settings Read` - `Zone Settings Write`
///
/// Security.txt configuration for a zone, including vulnerability reporting
/// contacts, disclosure policies, and other information published at
/// `/.well-known/security.txt` when enabled.
final class CloudflareSecurityTxt extends Resource {
  static const String tfType = 'cloudflare_security_txt';

  CloudflareSecurityTxt(
    super.localName, {
    TfArg<List<String>>? acknowledgments,
    TfArg<List<String>>? canonical,
    required TfArg<List<String>> contact,
    required TfArg<bool> enabled,
    TfArg<List<String>>? encryption,
    required TfArg<String> expires,
    TfArg<List<String>>? hiring,
    TfArg<List<String>>? policy,
    TfArg<String>? preferredLanguages,
    required RefTo<CloudflareZone> zoneId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'acknowledgments': ?acknowledgments,
           'canonical': ?canonical,
           'contact': contact,
           'enabled': enabled,
           'encryption': ?encryption,
           'expires': expires,
           'hiring': ?hiring,
           'policy': ?policy,
           'preferred_languages': ?preferredLanguages,
           'zone_id': zoneId.encodeAs('id'),
         },
       );

  @override
  Set<String> get sensitiveFields => _cloudflareSecurityTxtSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareSecurityTxt>`.
  RefTo<CloudflareSecurityTxt> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `acknowledgments` attribute.
  TfRef<List<String>> get acknowledgments =>
      TfRef.attribute<List<String>>(this, 'acknowledgments');

  /// Reference to `canonical` attribute.
  TfRef<List<String>> get canonical =>
      TfRef.attribute<List<String>>(this, 'canonical');

  /// Reference to `contact` attribute.
  TfRef<List<String>> get contact =>
      TfRef.attribute<List<String>>(this, 'contact');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `encryption` attribute.
  TfRef<List<String>> get encryption =>
      TfRef.attribute<List<String>>(this, 'encryption');

  /// Reference to `expires` attribute.
  TfRef<String> get expires => TfRef.attribute<String>(this, 'expires');

  /// Reference to `hiring` attribute.
  TfRef<List<String>> get hiring =>
      TfRef.attribute<List<String>>(this, 'hiring');

  /// Reference to `policy` attribute.
  TfRef<List<String>> get policy =>
      TfRef.attribute<List<String>>(this, 'policy');

  /// Reference to `preferred_languages` attribute.
  TfRef<String> get preferredLanguages =>
      TfRef.attribute<String>(this, 'preferred_languages');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
