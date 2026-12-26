// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../appsync/aws_appsync_graphql_api.dart' show AwsAppsyncGraphqlApi;

/// Sensitive field paths for `aws_appsync_source_api_association`.
const Set<String> _awsAppsyncSourceApiAssociationSensitive = <String>{};

/// Exactly one of `merged_api_arn`, `merged_api_id` on `aws_appsync_source_api_association`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.mergedApiArn(...)`.
sealed class AppsyncSourceApiAssociationMergedApi {
  const AppsyncSourceApiAssociationMergedApi();

  /// Sets `merged_api_arn`.
  const factory AppsyncSourceApiAssociationMergedApi.mergedApiArn(
    TfArg<String> mergedApiArn,
  ) = AppsyncSourceApiAssociationMergedApiArn;

  /// Sets `merged_api_id`.
  const factory AppsyncSourceApiAssociationMergedApi.mergedApiId(
    RefTo<AwsAppsyncGraphqlApi> mergedApiId,
  ) = AppsyncSourceApiAssociationMergedApiId;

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

/// The [AppsyncSourceApiAssociationMergedApi.mergedApiArn] choice: sets `merged_api_arn`.
final class AppsyncSourceApiAssociationMergedApiArn
    extends AppsyncSourceApiAssociationMergedApi {
  const AppsyncSourceApiAssociationMergedApiArn(this.mergedApiArn);

  final TfArg<String> mergedApiArn;

  @internal
  @override
  String get blockKey => 'merged_api_arn';

  @internal
  @override
  Map<String, Object?> encode() => {'merged_api_arn': mergedApiArn.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'merged_api_arn': mergedApiArn};
}

/// The [AppsyncSourceApiAssociationMergedApi.mergedApiId] choice: sets `merged_api_id`.
final class AppsyncSourceApiAssociationMergedApiId
    extends AppsyncSourceApiAssociationMergedApi {
  const AppsyncSourceApiAssociationMergedApiId(this.mergedApiId);

  final RefTo<AwsAppsyncGraphqlApi> mergedApiId;

  @internal
  @override
  String get blockKey => 'merged_api_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'merged_api_id': mergedApiId.encodeAs('id').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'merged_api_id': mergedApiId.encodeAs('id'),
  };
}

/// Exactly one of `source_api_arn`, `source_api_id` on `aws_appsync_source_api_association`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.sourceApiArn(...)`.
sealed class AppsyncSourceApiAssociationSourceApi {
  const AppsyncSourceApiAssociationSourceApi();

  /// Sets `source_api_arn`.
  const factory AppsyncSourceApiAssociationSourceApi.sourceApiArn(
    TfArg<String> sourceApiArn,
  ) = AppsyncSourceApiAssociationSourceApiArn;

  /// Sets `source_api_id`.
  const factory AppsyncSourceApiAssociationSourceApi.sourceApiId(
    RefTo<AwsAppsyncGraphqlApi> sourceApiId,
  ) = AppsyncSourceApiAssociationSourceApiId;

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

/// The [AppsyncSourceApiAssociationSourceApi.sourceApiArn] choice: sets `source_api_arn`.
final class AppsyncSourceApiAssociationSourceApiArn
    extends AppsyncSourceApiAssociationSourceApi {
  const AppsyncSourceApiAssociationSourceApiArn(this.sourceApiArn);

  final TfArg<String> sourceApiArn;

  @internal
  @override
  String get blockKey => 'source_api_arn';

  @internal
  @override
  Map<String, Object?> encode() => {'source_api_arn': sourceApiArn.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'source_api_arn': sourceApiArn};
}

/// The [AppsyncSourceApiAssociationSourceApi.sourceApiId] choice: sets `source_api_id`.
final class AppsyncSourceApiAssociationSourceApiId
    extends AppsyncSourceApiAssociationSourceApi {
  const AppsyncSourceApiAssociationSourceApiId(this.sourceApiId);

  final RefTo<AwsAppsyncGraphqlApi> sourceApiId;

  @internal
  @override
  String get blockKey => 'source_api_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'source_api_id': sourceApiId.encodeAs('id').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'source_api_id': sourceApiId.encodeAs('id'),
  };
}

/// Factory wrapper for `aws_appsync_source_api_association`.
final class AwsAppsyncSourceApiAssociation extends Resource {
  AwsAppsyncSourceApiAssociation(
    super.localName, {
    TfArg<String>? description,
    required AppsyncSourceApiAssociationMergedApi mergedApi,
    TfArg<String>? region,
    required AppsyncSourceApiAssociationSourceApi sourceApi,
    TfArg<List<Map<String, Object?>>>? sourceApiAssociationConfig,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           ...mergedApi.argMap,
           'region': ?region,
           ...sourceApi.argMap,
           'source_api_association_config': ?sourceApiAssociationConfig,
         },
       );

  static const String tfType = 'aws_appsync_source_api_association';

  @override
  Set<String> get sensitiveFields => _awsAppsyncSourceApiAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsAppsyncSourceApiAssociation>`.
  RefTo<AwsAppsyncSourceApiAssociation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `association_id` attribute.
  TfRef<String> get associationId =>
      TfRef.attribute<String>(this, 'association_id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `merged_api_arn` attribute.
  TfRef<String> get mergedApiArn =>
      TfRef.attribute<String>(this, 'merged_api_arn');

  /// Reference to `merged_api_id` attribute.
  TfRef<String> get mergedApiId =>
      TfRef.attribute<String>(this, 'merged_api_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `source_api_arn` attribute.
  TfRef<String> get sourceApiArn =>
      TfRef.attribute<String>(this, 'source_api_arn');

  /// Reference to `source_api_association_config` attribute.
  TfRef<List<Map<String, Object?>>> get sourceApiAssociationConfig =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'source_api_association_config',
      );

  /// Reference to `source_api_id` attribute.
  TfRef<String> get sourceApiId =>
      TfRef.attribute<String>(this, 'source_api_id');
}
