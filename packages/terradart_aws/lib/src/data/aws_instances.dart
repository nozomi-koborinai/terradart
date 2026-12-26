// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_instances`.
const Set<String> _awsInstancesSensitive = <String>{};

/// Data Instances Instance State enum for `instance_state_names`.
extension type const DataInstancesInstanceStateNames._(TfArg<String> _)
    implements TfArg<String> {
  DataInstancesInstanceStateNames.variable(String name)
    : this._(TfArg.variable(name));
  DataInstancesInstanceStateNames.expression(String template)
    : this._(TfArg.expression(template));
  const DataInstancesInstanceStateNames.arg(TfArg<String> arg) : this._(arg);
  DataInstancesInstanceStateNames.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const pending = DataInstancesInstanceStateNames._(
    TfArgLiteral('pending'),
  );
  static const running = DataInstancesInstanceStateNames._(
    TfArgLiteral('running'),
  );
  static const shuttingDown = DataInstancesInstanceStateNames._(
    TfArgLiteral('shutting-down'),
  );
  static const terminated = DataInstancesInstanceStateNames._(
    TfArgLiteral('terminated'),
  );
  static const stopping = DataInstancesInstanceStateNames._(
    TfArgLiteral('stopping'),
  );
  static const stopped = DataInstancesInstanceStateNames._(
    TfArgLiteral('stopped'),
  );

  static const List<DataInstancesInstanceStateNames> values = [
    pending,
    running,
    shuttingDown,
    terminated,
    stopping,
    stopped,
  ];
}

/// Typed helper for the `filter` block of
/// `aws_instances` (derived from provider schema).
@immutable
final class DataInstancesFilter {
  const DataInstancesFilter({required this.name, required this.values});

  final TfArg<String> name;

  final TfArg<List<String>> values;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'values': values.toTfJson(),
  };
}

/// Factory wrapper for `aws_instances`.
final class DataAwsInstances extends Data {
  DataAwsInstances(
    super.localName, {
    List<DataInstancesInstanceStateNames>? instanceStateNames,
    TfArg<Map<String, String>>? instanceTags,
    TfArg<String>? region,
    List<DataInstancesFilter>? filter,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'instance_state_names': ?instanceStateNames?.encode(),
           'instance_tags': ?instanceTags,
           'region': ?region,
           if (filter != null)
             'filter': TfArg.literal([for (final e in filter) e.encode()]),
         },
       );

  static const String tfType = 'aws_instances';

  @override
  Set<String> get sensitiveFields => _awsInstancesSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `ids` attribute.
  TfRef<List<String>> get ids => TfRef.attribute<List<String>>(this, 'ids');

  /// Reference to `ipv6_addresses` attribute.
  TfRef<List<String>> get ipv6Addresses =>
      TfRef.attribute<List<String>>(this, 'ipv6_addresses');

  /// Reference to `private_ips` attribute.
  TfRef<List<String>> get privateIps =>
      TfRef.attribute<List<String>>(this, 'private_ips');

  /// Reference to `public_ips` attribute.
  TfRef<List<String>> get publicIps =>
      TfRef.attribute<List<String>>(this, 'public_ips');

  /// Reference to `instance_state_names` attribute.
  TfRef<List<String>> get instanceStateNames =>
      TfRef.attribute<List<String>>(this, 'instance_state_names');

  /// Reference to `instance_tags` attribute.
  TfRef<Map<String, String>> get instanceTags =>
      TfRef.attribute<Map<String, String>>(this, 'instance_tags');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
