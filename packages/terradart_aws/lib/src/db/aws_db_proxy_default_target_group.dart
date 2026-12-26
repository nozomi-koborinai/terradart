// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../db/aws_db_proxy.dart' show AwsDbProxy;

/// Sensitive field paths for `aws_db_proxy_default_target_group`.
const Set<String> _awsDbProxyDefaultTargetGroupSensitive = <String>{};

/// Typed helper for the `connection_pool_config` block of
/// `aws_db_proxy_default_target_group` (derived from provider schema).
@immutable
final class DbProxyDefaultTargetGroupConnectionPoolConfig {
  const DbProxyDefaultTargetGroupConnectionPoolConfig({
    this.connectionBorrowTimeout,
    this.initQuery,
    this.maxConnectionsPercent,
    this.maxIdleConnectionsPercent,
    this.sessionPinningFilters,
  });

  final TfArg<num>? connectionBorrowTimeout;

  final TfArg<String>? initQuery;

  final TfArg<num>? maxConnectionsPercent;

  final TfArg<num>? maxIdleConnectionsPercent;

  final List<DbProxyDefaultTargetGroupSessionPinningFilters>?
  sessionPinningFilters;

  @internal
  Map<String, Object?> encode() => {
    'connection_borrow_timeout': ?connectionBorrowTimeout?.toTfJson(),
    'init_query': ?initQuery?.toTfJson(),
    'max_connections_percent': ?maxConnectionsPercent?.toTfJson(),
    'max_idle_connections_percent': ?maxIdleConnectionsPercent?.toTfJson(),
    'session_pinning_filters': ?sessionPinningFilters?.toTfJson(),
  };
}

/// `session_pinning_filters` — derived from the provider schema description.
extension type const DbProxyDefaultTargetGroupSessionPinningFilters._(
  TfArg<String> _
)
    implements TfArg<String> {
  DbProxyDefaultTargetGroupSessionPinningFilters.variable(String name)
    : this._(TfArg.variable(name));
  DbProxyDefaultTargetGroupSessionPinningFilters.expression(String template)
    : this._(TfArg.expression(template));
  const DbProxyDefaultTargetGroupSessionPinningFilters.arg(TfArg<String> arg)
    : this._(arg);
  DbProxyDefaultTargetGroupSessionPinningFilters.allOf(
    TfArg<List<String>> whole,
  ) : this._(TfArgAll(whole));

  static const excludeVariableSets =
      DbProxyDefaultTargetGroupSessionPinningFilters._(
        TfArgLiteral('EXCLUDE_VARIABLE_SETS'),
      );

  static const List<DbProxyDefaultTargetGroupSessionPinningFilters> values = [
    excludeVariableSets,
  ];
}

/// Factory wrapper for `aws_db_proxy_default_target_group`.
final class AwsDbProxyDefaultTargetGroup extends Resource {
  AwsDbProxyDefaultTargetGroup(
    super.localName, {
    required RefTo<AwsDbProxy> dbProxyName,
    TfArg<String>? region,
    DbProxyDefaultTargetGroupConnectionPoolConfig? connectionPoolConfig,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'db_proxy_name': dbProxyName.encodeAs('name'),
           'region': ?region,
           if (connectionPoolConfig != null)
             'connection_pool_config': TfArg.literal(
               connectionPoolConfig.encode(),
             ),
         },
       );

  static const String tfType = 'aws_db_proxy_default_target_group';

  @override
  Set<String> get sensitiveFields => _awsDbProxyDefaultTargetGroupSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDbProxyDefaultTargetGroup>`.
  RefTo<AwsDbProxyDefaultTargetGroup> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `db_proxy_name` attribute.
  TfRef<String> get dbProxyName =>
      TfRef.attribute<String>(this, 'db_proxy_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
