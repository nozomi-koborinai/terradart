// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../connect/aws_connect_hours_of_operation.dart';
import '../connect/aws_connect_instance.dart' show AwsConnectInstance;

/// Sensitive field paths for `aws_connect_hours_of_operation`.
const Set<String> _awsConnectHoursOfOperationSensitive = <String>{};

/// Exactly one of `hours_of_operation_id`, `name` on `data.aws_connect_hours_of_operation`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.hoursOfOperationId(...)`.
sealed class DataConnectHoursOfOperationLookup {
  const DataConnectHoursOfOperationLookup();

  /// Sets `hours_of_operation_id`.
  const factory DataConnectHoursOfOperationLookup.hoursOfOperationId(
    TfArg<String> hoursOfOperationId,
  ) = DataConnectHoursOfOperationLookupHoursOfOperationId;

  /// Sets `name`.
  const factory DataConnectHoursOfOperationLookup.name(TfArg<String> name) =
      DataConnectHoursOfOperationLookupName;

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

/// The [DataConnectHoursOfOperationLookup.hoursOfOperationId] choice: sets `hours_of_operation_id`.
final class DataConnectHoursOfOperationLookupHoursOfOperationId
    extends DataConnectHoursOfOperationLookup {
  const DataConnectHoursOfOperationLookupHoursOfOperationId(
    this.hoursOfOperationId,
  );

  final TfArg<String> hoursOfOperationId;

  @internal
  @override
  String get blockKey => 'hours_of_operation_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'hours_of_operation_id': hoursOfOperationId.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'hours_of_operation_id': hoursOfOperationId,
  };
}

/// The [DataConnectHoursOfOperationLookup.name] choice: sets `name`.
final class DataConnectHoursOfOperationLookupName
    extends DataConnectHoursOfOperationLookup {
  const DataConnectHoursOfOperationLookupName(this.name);

  final TfArg<String> name;

  @internal
  @override
  String get blockKey => 'name';

  @internal
  @override
  Map<String, Object?> encode() => {'name': name.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'name': name};
}

/// Factory wrapper for `aws_connect_hours_of_operation`.
final class DataAwsConnectHoursOfOperation extends Data {
  DataAwsConnectHoursOfOperation(
    super.localName, {
    required DataConnectHoursOfOperationLookup lookup,
    required RefTo<AwsConnectInstance> instanceId,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...lookup.argMap,
           'instance_id': instanceId.encodeAs('id'),
           'region': ?region,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_connect_hours_of_operation';

  @override
  Set<String> get sensitiveFields => _awsConnectHoursOfOperationSensitive;

  /// A reference to the `aws_connect_hours_of_operation` this data source reads, for
  /// arguments typed `RefTo<AwsConnectHoursOfOperation>`.
  RefTo<AwsConnectHoursOfOperation> get ref =>
      refAs<AwsConnectHoursOfOperation>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `config` attribute.
  TfRef<List<Map<String, Object?>>> get config =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'config');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `time_zone` attribute.
  TfRef<String> get timeZone => TfRef.attribute<String>(this, 'time_zone');

  /// Reference to `hours_of_operation_id` attribute.
  TfRef<String> get hoursOfOperationId =>
      TfRef.attribute<String>(this, 'hours_of_operation_id');

  /// Reference to `instance_id` attribute.
  TfRef<String> get instanceId => TfRef.attribute<String>(this, 'instance_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
