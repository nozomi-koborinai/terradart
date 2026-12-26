// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../apigee/google_apigee_instance.dart' show GoogleApigeeInstance;

/// Sensitive field paths for `google_apigee_nat_address`.
const Set<String> _googleApigeeNatAddressSensitive = <String>{};

/// Factory wrapper for `google_apigee_nat_address`.
///
/// Apigee NAT (network address translation) address. A NAT address is a static
/// external IP address used for Internet egress traffic. This is not avaible
/// for Apigee hybrid.
///
/// Apigee **NAT address** — northbound NAT IP on an Apigee instance.
///
/// **Cost / apply:** gcp-cost: no dedicated NAT-address SKU under Apigee
/// `1C2D-8C78-EC58` (list_skus keyword NAT/network → 0). billing-behavior:
/// requires a never_apply [GoogleApigeeInstance] (Gateway Node Hours
/// `0136-18C1-DD41` **$1.025/h**). Debt-only on `terradart-validate`.
/// **Never** wire into apply-smoke.
final class GoogleApigeeNatAddress extends Resource {
  GoogleApigeeNatAddress(
    super.localName, {
    required TfArg<String> name,
    required RefTo<GoogleApigeeInstance> instanceId,
    TfArg<bool>? activate,
    TfArg<String>? deletionPolicy,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'instance_id': instanceId.encodeAs('id'),
           'activate': ?activate,
           'deletion_policy': ?deletionPolicy,
         },
       );

  static const String tfType = 'google_apigee_nat_address';

  @override
  Set<String> get sensitiveFields => _googleApigeeNatAddressSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleApigeeNatAddress>`.
  RefTo<GoogleApigeeNatAddress> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `ip_address` attribute.
  TfRef<String> get ipAddress => TfRef.attribute<String>(this, 'ip_address');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `activate` attribute.
  TfRef<bool> get activate => TfRef.attribute<bool>(this, 'activate');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `instance_id` attribute.
  TfRef<String> get instanceId => TfRef.attribute<String>(this, 'instance_id');
}
