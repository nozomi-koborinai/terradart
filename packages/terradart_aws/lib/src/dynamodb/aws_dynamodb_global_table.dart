// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../dynamodb/aws_dynamodb_table.dart' show AwsDynamodbTable;

/// Sensitive field paths for `aws_dynamodb_global_table`.
const Set<String> _awsDynamodbGlobalTableSensitive = <String>{};

/// Typed helper for the `replica` block of
/// `aws_dynamodb_global_table` (derived from provider schema).
@immutable
final class DynamodbGlobalTableReplica {
  const DynamodbGlobalTableReplica({required this.regionName});

  final TfArg<String> regionName;

  @internal
  Map<String, Object?> encode() => {'region_name': regionName.toTfJson()};
}

/// Factory wrapper for `aws_dynamodb_global_table`.
final class AwsDynamodbGlobalTable extends Resource {
  AwsDynamodbGlobalTable(
    super.localName, {
    required RefTo<AwsDynamodbTable> name,
    TfArg<String>? region,
    required List<DynamodbGlobalTableReplica> replica,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name.encodeAs('name'),
           'region': ?region,
           'replica': TfArg.literal([for (final e in replica) e.encode()]),
         },
       );

  static const String tfType = 'aws_dynamodb_global_table';

  @override
  Set<String> get sensitiveFields => _awsDynamodbGlobalTableSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDynamodbGlobalTable>`.
  RefTo<AwsDynamodbGlobalTable> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
