// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_dx_hosted_connection`.
const Set<String> _awsDxHostedConnectionSensitive = <String>{};

/// Dx Hosted Connection enum for `bandwidth`.
extension type const DxHostedConnectionBandwidth._(TfArg<String> _)
    implements TfArg<String> {
  DxHostedConnectionBandwidth.variable(String name)
    : this._(TfArg.variable(name));
  DxHostedConnectionBandwidth.expression(String template)
    : this._(TfArg.expression(template));
  const DxHostedConnectionBandwidth.arg(TfArg<String> arg) : this._(arg);

  static const v1gbps = DxHostedConnectionBandwidth._(TfArgLiteral('1Gbps'));
  static const v2gbps = DxHostedConnectionBandwidth._(TfArgLiteral('2Gbps'));
  static const v5gbps = DxHostedConnectionBandwidth._(TfArgLiteral('5Gbps'));
  static const v10gbps = DxHostedConnectionBandwidth._(TfArgLiteral('10Gbps'));
  static const v25gbps = DxHostedConnectionBandwidth._(TfArgLiteral('25Gbps'));
  static const v100gbps = DxHostedConnectionBandwidth._(
    TfArgLiteral('100Gbps'),
  );
  static const v400gbps = DxHostedConnectionBandwidth._(
    TfArgLiteral('400Gbps'),
  );
  static const v50mbps = DxHostedConnectionBandwidth._(TfArgLiteral('50Mbps'));
  static const v100mbps = DxHostedConnectionBandwidth._(
    TfArgLiteral('100Mbps'),
  );
  static const v200mbps = DxHostedConnectionBandwidth._(
    TfArgLiteral('200Mbps'),
  );
  static const v300mbps = DxHostedConnectionBandwidth._(
    TfArgLiteral('300Mbps'),
  );
  static const v400mbps = DxHostedConnectionBandwidth._(
    TfArgLiteral('400Mbps'),
  );
  static const v500mbps = DxHostedConnectionBandwidth._(
    TfArgLiteral('500Mbps'),
  );

  static const List<DxHostedConnectionBandwidth> values = [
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

/// Factory wrapper for `aws_dx_hosted_connection`.
final class AwsDxHostedConnection extends Resource {
  AwsDxHostedConnection(
    super.localName, {
    required DxHostedConnectionBandwidth bandwidth,
    required TfArg<String> connectionId,
    required TfArg<String> name,
    required TfArg<String> ownerAccountId,
    required TfArg<num> vlan,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'bandwidth': bandwidth,
           'connection_id': connectionId,
           'name': name,
           'owner_account_id': ownerAccountId,
           'vlan': vlan,
         },
       );

  static const String tfType = 'aws_dx_hosted_connection';

  @override
  Set<String> get sensitiveFields => _awsDxHostedConnectionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDxHostedConnection>`.
  RefTo<AwsDxHostedConnection> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `aws_device` attribute.
  TfRef<String> get awsDevice => TfRef.attribute<String>(this, 'aws_device');

  /// Reference to `connection_region` attribute.
  TfRef<String> get connectionRegion =>
      TfRef.attribute<String>(this, 'connection_region');

  /// Reference to `has_logical_redundancy` attribute.
  TfRef<String> get hasLogicalRedundancy =>
      TfRef.attribute<String>(this, 'has_logical_redundancy');

  /// Reference to `jumbo_frame_capable` attribute.
  TfRef<bool> get jumboFrameCapable =>
      TfRef.attribute<bool>(this, 'jumbo_frame_capable');

  /// Reference to `lag_id` attribute.
  TfRef<String> get lagId => TfRef.attribute<String>(this, 'lag_id');

  /// Reference to `loa_issue_time` attribute.
  TfRef<String> get loaIssueTime =>
      TfRef.attribute<String>(this, 'loa_issue_time');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `partner_name` attribute.
  TfRef<String> get partnerName =>
      TfRef.attribute<String>(this, 'partner_name');

  /// Reference to `provider_name` attribute.
  TfRef<String> get providerName =>
      TfRef.attribute<String>(this, 'provider_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `bandwidth` attribute.
  TfRef<String> get bandwidth => TfRef.attribute<String>(this, 'bandwidth');

  /// Reference to `connection_id` attribute.
  TfRef<String> get connectionId =>
      TfRef.attribute<String>(this, 'connection_id');

  /// Reference to `owner_account_id` attribute.
  TfRef<String> get ownerAccountId =>
      TfRef.attribute<String>(this, 'owner_account_id');

  /// Reference to `vlan` attribute.
  TfRef<num> get vlan => TfRef.attribute<num>(this, 'vlan');
}
