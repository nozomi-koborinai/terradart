// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_vpc_ipam_pool.dart' show AwsVpcIpamPool;

/// Sensitive field paths for `aws_vpc_ipam_pool_cidr`.
const Set<String> _awsVpcIpamPoolCidrSensitive = <String>{};

/// At most one of `cidr`, `netmask_length` on `aws_vpc_ipam_pool_cidr`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.cidr(...)`.
sealed class VpcIpamPoolCidrRange {
  const VpcIpamPoolCidrRange();

  /// Sets `cidr`.
  const factory VpcIpamPoolCidrRange.cidr(TfArg<String> cidr) =
      VpcIpamPoolCidrRangeCidr;

  /// Sets `netmask_length`.
  const factory VpcIpamPoolCidrRange.netmaskLength(TfArg<num> netmaskLength) =
      VpcIpamPoolCidrRangeNetmaskLength;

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

/// The [VpcIpamPoolCidrRange.cidr] choice: sets `cidr`.
final class VpcIpamPoolCidrRangeCidr extends VpcIpamPoolCidrRange {
  const VpcIpamPoolCidrRangeCidr(this.cidr);

  final TfArg<String> cidr;

  @internal
  @override
  String get blockKey => 'cidr';

  @internal
  @override
  Map<String, Object?> encode() => {'cidr': cidr.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'cidr': cidr};
}

/// The [VpcIpamPoolCidrRange.netmaskLength] choice: sets `netmask_length`.
final class VpcIpamPoolCidrRangeNetmaskLength extends VpcIpamPoolCidrRange {
  const VpcIpamPoolCidrRangeNetmaskLength(this.netmaskLength);

  final TfArg<num> netmaskLength;

  @internal
  @override
  String get blockKey => 'netmask_length';

  @internal
  @override
  Map<String, Object?> encode() => {'netmask_length': netmaskLength.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'netmask_length': netmaskLength};
}

/// Typed helper for the `cidr_authorization_context` block of
/// `aws_vpc_ipam_pool_cidr` (derived from provider schema).
@immutable
final class VpcIpamPoolCidrAuthorizationContext {
  const VpcIpamPoolCidrAuthorizationContext({this.message, this.signature});

  final TfArg<String>? message;

  final TfArg<String>? signature;

  @internal
  Map<String, Object?> encode() => {
    'message': ?message?.toTfJson(),
    'signature': ?signature?.toTfJson(),
  };
}

/// Factory wrapper for `aws_vpc_ipam_pool_cidr`.
final class AwsVpcIpamPoolCidr extends Resource {
  AwsVpcIpamPoolCidr(
    super.localName, {
    VpcIpamPoolCidrRange? range,
    required RefTo<AwsVpcIpamPool> ipamPoolId,
    TfArg<String>? region,
    VpcIpamPoolCidrAuthorizationContext? cidrAuthorizationContext,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...?range?.argMap,
           'ipam_pool_id': ipamPoolId.encodeAs('id'),
           'region': ?region,
           if (cidrAuthorizationContext != null)
             'cidr_authorization_context': TfArg.literal(
               cidrAuthorizationContext.encode(),
             ),
         },
       );

  static const String tfType = 'aws_vpc_ipam_pool_cidr';

  @override
  Set<String> get sensitiveFields => _awsVpcIpamPoolCidrSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsVpcIpamPoolCidr>`.
  RefTo<AwsVpcIpamPoolCidr> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `ipam_pool_cidr_id` attribute.
  TfRef<String> get ipamPoolCidrId =>
      TfRef.attribute<String>(this, 'ipam_pool_cidr_id');

  /// Reference to `cidr` attribute.
  TfRef<String> get cidr => TfRef.attribute<String>(this, 'cidr');

  /// Reference to `ipam_pool_id` attribute.
  TfRef<String> get ipamPoolId => TfRef.attribute<String>(this, 'ipam_pool_id');

  /// Reference to `netmask_length` attribute.
  TfRef<num> get netmaskLength => TfRef.attribute<num>(this, 'netmask_length');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
