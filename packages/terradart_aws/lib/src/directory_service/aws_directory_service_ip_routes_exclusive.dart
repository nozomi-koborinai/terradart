// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../directory_service/aws_directory_service_directory.dart'
    show AwsDirectoryServiceDirectory;

/// Sensitive field paths for `aws_directory_service_ip_routes_exclusive`.
const Set<String> _awsDirectoryServiceIpRoutesExclusiveSensitive = <String>{};

/// Typed helper for the `ip_route` block of
/// `aws_directory_service_ip_routes_exclusive` (derived from provider schema).
@immutable
final class DirectoryServiceIpRoutesExclusiveIpRoute {
  const DirectoryServiceIpRoutesExclusiveIpRoute({
    required this.cidr,
    this.description,
  });

  final DirectoryServiceIpRoutesExclusiveCidr cidr;

  final TfArg<String>? description;

  @internal
  Map<String, Object?> encode() => {
    ...cidr.encode(),
    'description': ?description?.toTfJson(),
  };
}

/// Exactly one of `cidr_ip`, `cidr_ipv6` on the `ip_route` block of `aws_directory_service_ip_routes_exclusive`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.cidrIp(...)`.
sealed class DirectoryServiceIpRoutesExclusiveCidr {
  const DirectoryServiceIpRoutesExclusiveCidr();

  /// Sets `cidr_ip`.
  const factory DirectoryServiceIpRoutesExclusiveCidr.cidrIp(
    TfArg<String> cidrIp,
  ) = DirectoryServiceIpRoutesExclusiveCidrIp;

  /// Sets `cidr_ipv6`.
  const factory DirectoryServiceIpRoutesExclusiveCidr.cidrIpv6(
    TfArg<String> cidrIpv6,
  ) = DirectoryServiceIpRoutesExclusiveCidrIpv6;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [DirectoryServiceIpRoutesExclusiveCidr.cidrIp] choice: sets `cidr_ip`.
final class DirectoryServiceIpRoutesExclusiveCidrIp
    extends DirectoryServiceIpRoutesExclusiveCidr {
  const DirectoryServiceIpRoutesExclusiveCidrIp(this.cidrIp);

  final TfArg<String> cidrIp;

  @internal
  @override
  String get blockKey => 'cidr_ip';

  @internal
  @override
  Map<String, Object?> encode() => {'cidr_ip': cidrIp.toTfJson()};
}

/// The [DirectoryServiceIpRoutesExclusiveCidr.cidrIpv6] choice: sets `cidr_ipv6`.
final class DirectoryServiceIpRoutesExclusiveCidrIpv6
    extends DirectoryServiceIpRoutesExclusiveCidr {
  const DirectoryServiceIpRoutesExclusiveCidrIpv6(this.cidrIpv6);

  final TfArg<String> cidrIpv6;

  @internal
  @override
  String get blockKey => 'cidr_ipv6';

  @internal
  @override
  Map<String, Object?> encode() => {'cidr_ipv6': cidrIpv6.toTfJson()};
}

/// Factory wrapper for `aws_directory_service_ip_routes_exclusive`.
///
/// Takes over all IP routes of the directory: routes that are not declared here
/// are removed, including those of an [AwsDirectoryServiceIpRoute]. Destroying
/// it leaves the routes in place.
final class AwsDirectoryServiceIpRoutesExclusive extends Resource {
  AwsDirectoryServiceIpRoutesExclusive(
    super.localName, {
    required RefTo<AwsDirectoryServiceDirectory> directoryId,
    TfArg<String>? region,
    TfArg<bool>? updateSecurityGroupForDirectoryControllers,
    List<DirectoryServiceIpRoutesExclusiveIpRoute>? ipRoute,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'directory_id': directoryId.encodeAs('id'),
           'region': ?region,
           'update_security_group_for_directory_controllers':
               ?updateSecurityGroupForDirectoryControllers,
           if (ipRoute != null)
             'ip_route': TfArg.literal([for (final e in ipRoute) e.encode()]),
         },
       );

  static const String tfType = 'aws_directory_service_ip_routes_exclusive';

  @override
  Set<String> get sensitiveFields =>
      _awsDirectoryServiceIpRoutesExclusiveSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDirectoryServiceIpRoutesExclusive>`.
  RefTo<AwsDirectoryServiceIpRoutesExclusive> get ref => RefTo.of(this);

  /// Reference to `directory_id` attribute.
  TfRef<String> get directoryId =>
      TfRef.attribute<String>(this, 'directory_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `update_security_group_for_directory_controllers` attribute.
  TfRef<bool> get updateSecurityGroupForDirectoryControllers =>
      TfRef.attribute<bool>(
        this,
        'update_security_group_for_directory_controllers',
      );
}
