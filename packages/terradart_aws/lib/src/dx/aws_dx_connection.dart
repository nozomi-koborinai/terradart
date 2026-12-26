// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_dx_connection`.
const Set<String> _awsDxConnectionSensitive = <String>{};

/// Dx Connection enum for `bandwidth`.
extension type const DxConnectionBandwidth._(TfArg<String> _)
    implements TfArg<String> {
  DxConnectionBandwidth.variable(String name) : this._(TfArg.variable(name));
  DxConnectionBandwidth.expression(String template)
    : this._(TfArg.expression(template));
  const DxConnectionBandwidth.arg(TfArg<String> arg) : this._(arg);

  static const v1gbps = DxConnectionBandwidth._(TfArgLiteral('1Gbps'));
  static const v2gbps = DxConnectionBandwidth._(TfArgLiteral('2Gbps'));
  static const v5gbps = DxConnectionBandwidth._(TfArgLiteral('5Gbps'));
  static const v10gbps = DxConnectionBandwidth._(TfArgLiteral('10Gbps'));
  static const v25gbps = DxConnectionBandwidth._(TfArgLiteral('25Gbps'));
  static const v100gbps = DxConnectionBandwidth._(TfArgLiteral('100Gbps'));
  static const v400gbps = DxConnectionBandwidth._(TfArgLiteral('400Gbps'));
  static const v50mbps = DxConnectionBandwidth._(TfArgLiteral('50Mbps'));
  static const v100mbps = DxConnectionBandwidth._(TfArgLiteral('100Mbps'));
  static const v200mbps = DxConnectionBandwidth._(TfArgLiteral('200Mbps'));
  static const v300mbps = DxConnectionBandwidth._(TfArgLiteral('300Mbps'));
  static const v400mbps = DxConnectionBandwidth._(TfArgLiteral('400Mbps'));
  static const v500mbps = DxConnectionBandwidth._(TfArgLiteral('500Mbps'));

  static const List<DxConnectionBandwidth> values = [
    v1gbps,
    v2gbps,
    v5gbps,
    v10gbps,
    v25gbps,
    v100gbps,
    v400gbps,
    v50mbps,
    v100mbps,
    v200mbps,
    v300mbps,
    v400mbps,
    v500mbps,
  ];
}

/// Dx Connection Encryption enum for `encryption_mode`.
extension type const DxConnectionEncryptionMode._(TfArg<String> _)
    implements TfArg<String> {
  DxConnectionEncryptionMode.variable(String name)
    : this._(TfArg.variable(name));
  DxConnectionEncryptionMode.expression(String template)
    : this._(TfArg.expression(template));
  const DxConnectionEncryptionMode.arg(TfArg<String> arg) : this._(arg);

  static const noEncrypt = DxConnectionEncryptionMode._(
    TfArgLiteral('no_encrypt'),
  );
  static const shouldEncrypt = DxConnectionEncryptionMode._(
    TfArgLiteral('should_encrypt'),
  );
  static const mustEncrypt = DxConnectionEncryptionMode._(
    TfArgLiteral('must_encrypt'),
  );

  static const List<DxConnectionEncryptionMode> values = [
    noEncrypt,
    shouldEncrypt,
    mustEncrypt,
  ];
}

/// Factory wrapper for `aws_dx_connection`.
final class AwsDxConnection extends Resource {
  AwsDxConnection(
    super.localName, {
    required DxConnectionBandwidth bandwidth,
    DxConnectionEncryptionMode? encryptionMode,
    required TfArg<String> location,
    required TfArg<String> name,
    TfArg<String>? providerName,
    TfArg<String>? region,
    TfArg<bool>? requestMacsec,
    TfArg<bool>? skipDestroy,
    TfArg<Map<String, String>>? tags,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'bandwidth': bandwidth,
           'encryption_mode': ?encryptionMode,
           'location': location,
           'name': name,
           'provider_name': ?providerName,
           'region': ?region,
           'request_macsec': ?requestMacsec,
           'skip_destroy': ?skipDestroy,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_dx_connection';

  @override
  Set<String> get sensitiveFields => _awsDxConnectionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDxConnection>`.
  RefTo<AwsDxConnection> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `aws_device` attribute.
  TfRef<String> get awsDevice => TfRef.attribute<String>(this, 'aws_device');

  /// Reference to `has_logical_redundancy` attribute.
  TfRef<String> get hasLogicalRedundancy =>
      TfRef.attribute<String>(this, 'has_logical_redundancy');

  /// Reference to `jumbo_frame_capable` attribute.
  TfRef<bool> get jumboFrameCapable =>
      TfRef.attribute<bool>(this, 'jumbo_frame_capable');

  /// Reference to `macsec_capable` attribute.
  TfRef<bool> get macsecCapable =>
      TfRef.attribute<bool>(this, 'macsec_capable');

  /// Reference to `owner_account_id` attribute.
  TfRef<String> get ownerAccountId =>
      TfRef.attribute<String>(this, 'owner_account_id');

  /// Reference to `partner_name` attribute.
  TfRef<String> get partnerName =>
      TfRef.attribute<String>(this, 'partner_name');

  /// Reference to `port_encryption_status` attribute.
  TfRef<String> get portEncryptionStatus =>
      TfRef.attribute<String>(this, 'port_encryption_status');

  /// Reference to `prefix_pool_size_ipv4` attribute.
  TfRef<num> get prefixPoolSizeIpv4 =>
      TfRef.attribute<num>(this, 'prefix_pool_size_ipv4');

  /// Reference to `prefix_pool_size_ipv6` attribute.
  TfRef<num> get prefixPoolSizeIpv6 =>
      TfRef.attribute<num>(this, 'prefix_pool_size_ipv6');

  /// Reference to `prefix_pool_unallocated_count_ipv4` attribute.
  TfRef<num> get prefixPoolUnallocatedCountIpv4 =>
      TfRef.attribute<num>(this, 'prefix_pool_unallocated_count_ipv4');

  /// Reference to `prefix_pool_unallocated_count_ipv6` attribute.
  TfRef<num> get prefixPoolUnallocatedCountIpv6 =>
      TfRef.attribute<num>(this, 'prefix_pool_unallocated_count_ipv6');

  /// Reference to `rate_limiter_status` attribute.
  TfRef<List<Map<String, Object?>>> get rateLimiterStatus =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'rate_limiter_status');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `vlan_id` attribute.
  TfRef<num> get vlanId => TfRef.attribute<num>(this, 'vlan_id');

  /// Reference to `bandwidth` attribute.
  TfRef<String> get bandwidth => TfRef.attribute<String>(this, 'bandwidth');

  /// Reference to `encryption_mode` attribute.
  TfRef<String> get encryptionMode =>
      TfRef.attribute<String>(this, 'encryption_mode');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `provider_name` attribute.
  TfRef<String> get providerName =>
      TfRef.attribute<String>(this, 'provider_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `request_macsec` attribute.
  TfRef<bool> get requestMacsec =>
      TfRef.attribute<bool>(this, 'request_macsec');

  /// Reference to `skip_destroy` attribute.
  TfRef<bool> get skipDestroy => TfRef.attribute<bool>(this, 'skip_destroy');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
