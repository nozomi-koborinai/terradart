// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../batch/aws_batch_job_definition.dart';

/// Sensitive field paths for `aws_batch_job_definition`.
const Set<String> _awsBatchJobDefinitionSensitive = <String>{};

/// Data Batch Job Definition enum for `status`.
extension type const DataBatchJobDefinitionStatus._(TfArg<String> _)
    implements TfArg<String> {
  DataBatchJobDefinitionStatus.variable(String name)
    : this._(TfArg.variable(name));
  DataBatchJobDefinitionStatus.expression(String template)
    : this._(TfArg.expression(template));
  const DataBatchJobDefinitionStatus.arg(TfArg<String> arg) : this._(arg);

  static const inactive = DataBatchJobDefinitionStatus._(
    TfArgLiteral('INACTIVE'),
  );
  static const active = DataBatchJobDefinitionStatus._(TfArgLiteral('ACTIVE'));

  static const List<DataBatchJobDefinitionStatus> values = [inactive, active];
}

/// Exactly one of `arn`, `name` on `data.aws_batch_job_definition`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.arn(...)`.
sealed class DataBatchJobDefinitionLookup {
  const DataBatchJobDefinitionLookup();

  /// Sets `arn`.
  const factory DataBatchJobDefinitionLookup.arn(TfArg<String> arn) =
      DataBatchJobDefinitionLookupArn;

  /// Sets `name`.
  const factory DataBatchJobDefinitionLookup.name(TfArg<String> name) =
      DataBatchJobDefinitionLookupName;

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

/// The [DataBatchJobDefinitionLookup.arn] choice: sets `arn`.
final class DataBatchJobDefinitionLookupArn
    extends DataBatchJobDefinitionLookup {
  const DataBatchJobDefinitionLookupArn(this.arn);

  final TfArg<String> arn;

  @internal
  @override
  String get blockKey => 'arn';

  @internal
  @override
  Map<String, Object?> encode() => {'arn': arn.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'arn': arn};
}

/// The [DataBatchJobDefinitionLookup.name] choice: sets `name`.
final class DataBatchJobDefinitionLookupName
    extends DataBatchJobDefinitionLookup {
  const DataBatchJobDefinitionLookupName(this.name);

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

/// Factory wrapper for `aws_batch_job_definition`.
final class DataAwsBatchJobDefinition extends Data {
  DataAwsBatchJobDefinition(
    super.localName, {
    required DataBatchJobDefinitionLookup lookup,
    TfArg<String>? region,
    TfArg<num>? revision,
    DataBatchJobDefinitionStatus? status,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...lookup.argMap,
           'region': ?region,
           'revision': ?revision,
           'status': ?status,
         },
       );

  static const String tfType = 'aws_batch_job_definition';

  @override
  Set<String> get sensitiveFields => _awsBatchJobDefinitionSensitive;

  /// A reference to the `aws_batch_job_definition` this data source reads, for
  /// arguments typed `RefTo<AwsBatchJobDefinition>`.
  RefTo<AwsBatchJobDefinition> get ref => refAs<AwsBatchJobDefinition>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn_prefix` attribute.
  TfRef<String> get arnPrefix => TfRef.attribute<String>(this, 'arn_prefix');

  /// Reference to `container_orchestration_type` attribute.
  TfRef<String> get containerOrchestrationType =>
      TfRef.attribute<String>(this, 'container_orchestration_type');

  /// Reference to `eks_properties` attribute.
  TfRef<List<Map<String, Object?>>> get eksProperties =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'eks_properties');

  /// Reference to `node_properties` attribute.
  TfRef<List<Map<String, Object?>>> get nodeProperties =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'node_properties');

  /// Reference to `retry_strategy` attribute.
  TfRef<List<Map<String, Object?>>> get retryStrategy =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'retry_strategy');

  /// Reference to `scheduling_priority` attribute.
  TfRef<num> get schedulingPriority =>
      TfRef.attribute<num>(this, 'scheduling_priority');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `timeout` attribute.
  TfRef<List<Map<String, Object?>>> get timeout =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'timeout');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `revision` attribute.
  TfRef<num> get revision => TfRef.attribute<num>(this, 'revision');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');
}
