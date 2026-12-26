// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ram/aws_ram_resource_share.dart';

/// Sensitive field paths for `aws_ram_resource_share`.
const Set<String> _awsRamResourceShareSensitive = <String>{};

/// Data Ram Resource Share Resource enum for `resource_owner`.
extension type const DataRamResourceShareResourceOwner._(TfArg<String> _)
    implements TfArg<String> {
  DataRamResourceShareResourceOwner.variable(String name)
    : this._(TfArg.variable(name));
  DataRamResourceShareResourceOwner.expression(String template)
    : this._(TfArg.expression(template));
  const DataRamResourceShareResourceOwner.arg(TfArg<String> arg) : this._(arg);

  static const self = DataRamResourceShareResourceOwner._(TfArgLiteral('SELF'));
  static const otherAccounts = DataRamResourceShareResourceOwner._(
    TfArgLiteral('OTHER-ACCOUNTS'),
  );

  static const List<DataRamResourceShareResourceOwner> values = [
    self,
    otherAccounts,
  ];
}

/// Data Ram Resource Share Status enum for `resource_share_status`.
extension type const DataRamResourceShareStatusFilter._(TfArg<String> _)
    implements TfArg<String> {
  DataRamResourceShareStatusFilter.variable(String name)
    : this._(TfArg.variable(name));
  DataRamResourceShareStatusFilter.expression(String template)
    : this._(TfArg.expression(template));
  const DataRamResourceShareStatusFilter.arg(TfArg<String> arg) : this._(arg);

  static const pending = DataRamResourceShareStatusFilter._(
    TfArgLiteral('PENDING'),
  );
  static const active = DataRamResourceShareStatusFilter._(
    TfArgLiteral('ACTIVE'),
  );
  static const failed = DataRamResourceShareStatusFilter._(
    TfArgLiteral('FAILED'),
  );
  static const deleting = DataRamResourceShareStatusFilter._(
    TfArgLiteral('DELETING'),
  );
  static const deleted = DataRamResourceShareStatusFilter._(
    TfArgLiteral('DELETED'),
  );

  static const List<DataRamResourceShareStatusFilter> values = [
    pending,
    active,
    failed,
    deleting,
    deleted,
  ];
}

/// Typed helper for the `filter` block of
/// `aws_ram_resource_share` (derived from provider schema).
@immutable
final class DataRamResourceShareFilter {
  const DataRamResourceShareFilter({required this.name, required this.values});

  final TfArg<String> name;

  final TfArg<List<String>> values;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'values': values.toTfJson(),
  };
}

/// Factory wrapper for `aws_ram_resource_share`.
final class DataAwsRamResourceShare extends Data {
  DataAwsRamResourceShare(
    super.localName, {
    TfArg<String>? name,
    TfArg<String>? region,
    required DataRamResourceShareResourceOwner resourceOwner,
    DataRamResourceShareStatusFilter? resourceShareStatus,
    TfArg<Map<String, String>>? tags,
    List<DataRamResourceShareFilter>? filter,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': ?name,
           'region': ?region,
           'resource_owner': resourceOwner,
           'resource_share_status': ?resourceShareStatus,
           'tags': ?tags,
           if (filter != null)
             'filter': TfArg.literal([for (final e in filter) e.encode()]),
         },
       );

  static const String tfType = 'aws_ram_resource_share';

  @override
  Set<String> get sensitiveFields => _awsRamResourceShareSensitive;

  /// A reference to the `aws_ram_resource_share` this data source reads, for
  /// arguments typed `RefTo<AwsRamResourceShare>`.
  RefTo<AwsRamResourceShare> get ref => refAs<AwsRamResourceShare>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `owning_account_id` attribute.
  TfRef<String> get owningAccountId =>
      TfRef.attribute<String>(this, 'owning_account_id');

  /// Reference to `resource_arns` attribute.
  TfRef<List<String>> get resourceArns =>
      TfRef.attribute<List<String>>(this, 'resource_arns');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `resource_owner` attribute.
  TfRef<String> get resourceOwner =>
      TfRef.attribute<String>(this, 'resource_owner');

  /// Reference to `resource_share_status` attribute.
  TfRef<String> get resourceShareStatus =>
      TfRef.attribute<String>(this, 'resource_share_status');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
