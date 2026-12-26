// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../codestarconnections/aws_codestarconnections_connection.dart';

/// Sensitive field paths for `aws_codestarconnections_connection`.
const Set<String> _awsCodestarconnectionsConnectionSensitive = <String>{};

/// Exactly one of `arn`, `name` on `data.aws_codestarconnections_connection`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.arn(...)`.
sealed class DataCodestarconnectionsConnectionLookup {
  const DataCodestarconnectionsConnectionLookup();

  /// Sets `arn`.
  const factory DataCodestarconnectionsConnectionLookup.arn(TfArg<String> arn) =
      DataCodestarconnectionsConnectionLookupArn;

  /// Sets `name`.
  const factory DataCodestarconnectionsConnectionLookup.name(
    TfArg<String> name,
  ) = DataCodestarconnectionsConnectionLookupName;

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

/// The [DataCodestarconnectionsConnectionLookup.arn] choice: sets `arn`.
final class DataCodestarconnectionsConnectionLookupArn
    extends DataCodestarconnectionsConnectionLookup {
  const DataCodestarconnectionsConnectionLookupArn(this.arn);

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

/// The [DataCodestarconnectionsConnectionLookup.name] choice: sets `name`.
final class DataCodestarconnectionsConnectionLookupName
    extends DataCodestarconnectionsConnectionLookup {
  const DataCodestarconnectionsConnectionLookupName(this.name);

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

/// Factory wrapper for `aws_codestarconnections_connection`.
final class DataAwsCodestarconnectionsConnection extends Data {
  DataAwsCodestarconnectionsConnection(
    super.localName, {
    required DataCodestarconnectionsConnectionLookup lookup,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...lookup.argMap, 'region': ?region, 'tags': ?tags},
       );

  static const String tfType = 'aws_codestarconnections_connection';

  @override
  Set<String> get sensitiveFields => _awsCodestarconnectionsConnectionSensitive;

  /// A reference to the `aws_codestarconnections_connection` this data source reads, for
  /// arguments typed `RefTo<AwsCodestarconnectionsConnection>`.
  RefTo<AwsCodestarconnectionsConnection> get ref =>
      refAs<AwsCodestarconnectionsConnection>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `connection_status` attribute.
  TfRef<String> get connectionStatus =>
      TfRef.attribute<String>(this, 'connection_status');

  /// Reference to `host_arn` attribute.
  TfRef<String> get hostArn => TfRef.attribute<String>(this, 'host_arn');

  /// Reference to `provider_type` attribute.
  TfRef<String> get providerType =>
      TfRef.attribute<String>(this, 'provider_type');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
