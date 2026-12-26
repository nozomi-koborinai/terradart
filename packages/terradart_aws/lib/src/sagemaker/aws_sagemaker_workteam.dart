// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../cognito/aws_cognito_user_pool.dart' show AwsCognitoUserPool;
import '../cognito/aws_cognito_user_pool_client.dart'
    show AwsCognitoUserPoolClient;
import '../sagemaker/aws_sagemaker_workforce.dart' show AwsSagemakerWorkforce;
import '../sns/aws_sns_topic.dart' show AwsSnsTopic;

/// Sensitive field paths for `aws_sagemaker_workteam`.
const Set<String> _awsSagemakerWorkteamSensitive = <String>{};

/// Typed helper for the `member_definition` block of
/// `aws_sagemaker_workteam` (derived from provider schema).
@immutable
final class SagemakerWorkteamMemberDefinition {
  const SagemakerWorkteamMemberDefinition({
    this.cognitoMemberDefinition,
    this.oidcMemberDefinition,
  });

  final SagemakerWorkteamCognitoMemberDefinition? cognitoMemberDefinition;

  final SagemakerWorkteamOidcMemberDefinition? oidcMemberDefinition;

  @internal
  Map<String, Object?> encode() => {
    'cognito_member_definition': ?cognitoMemberDefinition?.encode(),
    'oidc_member_definition': ?oidcMemberDefinition?.encode(),
  };
}

/// Typed helper for the `member_definition.cognito_member_definition` block of
/// `aws_sagemaker_workteam` (derived from provider schema).
@immutable
final class SagemakerWorkteamCognitoMemberDefinition {
  const SagemakerWorkteamCognitoMemberDefinition({
    required this.clientId,
    required this.userGroup,
    required this.userPool,
  });

  final RefTo<AwsCognitoUserPoolClient> clientId;

  final TfArg<String> userGroup;

  final RefTo<AwsCognitoUserPool> userPool;

  @internal
  Map<String, Object?> encode() => {
    'client_id': clientId.encodeAs('id').toTfJson(),
    'user_group': userGroup.toTfJson(),
    'user_pool': userPool.encodeAs('id').toTfJson(),
  };
}

/// Typed helper for the `member_definition.oidc_member_definition` block of
/// `aws_sagemaker_workteam` (derived from provider schema).
@immutable
final class SagemakerWorkteamOidcMemberDefinition {
  const SagemakerWorkteamOidcMemberDefinition({required this.groups});

  final TfArg<List<String>> groups;

  @internal
  Map<String, Object?> encode() => {'groups': groups.toTfJson()};
}

/// Typed helper for the `notification_configuration` block of
/// `aws_sagemaker_workteam` (derived from provider schema).
@immutable
final class SagemakerWorkteamNotificationConfiguration {
  const SagemakerWorkteamNotificationConfiguration({this.notificationTopicArn});

  final RefTo<AwsSnsTopic>? notificationTopicArn;

  @internal
  Map<String, Object?> encode() => {
    'notification_topic_arn': ?notificationTopicArn?.encodeAs('arn').toTfJson(),
  };
}

/// Typed helper for the `worker_access_configuration` block of
/// `aws_sagemaker_workteam` (derived from provider schema).
@immutable
final class SagemakerWorkteamWorkerAccessConfiguration {
  const SagemakerWorkteamWorkerAccessConfiguration({this.s3Presign});

  final SagemakerWorkteamS3Presign? s3Presign;

  @internal
  Map<String, Object?> encode() => {'s3_presign': ?s3Presign?.encode()};
}

/// Typed helper for the `worker_access_configuration.s3_presign` block of
/// `aws_sagemaker_workteam` (derived from provider schema).
@immutable
final class SagemakerWorkteamS3Presign {
  const SagemakerWorkteamS3Presign({this.iamPolicyConstraints});

  final SagemakerWorkteamIamPolicyConstraints? iamPolicyConstraints;

  @internal
  Map<String, Object?> encode() => {
    'iam_policy_constraints': ?iamPolicyConstraints?.encode(),
  };
}

/// Exactly one of `source_ip`, `vpc_source_ip` on the `worker_access_configuration.s3_presign.iam_policy_constraints` block of `aws_sagemaker_workteam`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.sourceIp(...)`.
sealed class SagemakerWorkteamIamPolicyConstraints {
  const SagemakerWorkteamIamPolicyConstraints();

  /// Sets `source_ip`.
  const factory SagemakerWorkteamIamPolicyConstraints.sourceIp(
    SagemakerWorkteamSourceIp sourceIp,
  ) = SagemakerWorkteamIamPolicyConstraintsSourceIp;

  /// Sets `vpc_source_ip`.
  const factory SagemakerWorkteamIamPolicyConstraints.vpcSourceIp(
    SagemakerWorkteamVpcSourceIp vpcSourceIp,
  ) = SagemakerWorkteamIamPolicyConstraintsVpcSourceIp;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [SagemakerWorkteamIamPolicyConstraints.sourceIp] choice: sets `source_ip`.
final class SagemakerWorkteamIamPolicyConstraintsSourceIp
    extends SagemakerWorkteamIamPolicyConstraints {
  const SagemakerWorkteamIamPolicyConstraintsSourceIp(this.sourceIp);

  final SagemakerWorkteamSourceIp sourceIp;

  @internal
  @override
  String get blockKey => 'source_ip';

  @internal
  @override
  Map<String, Object?> encode() => {'source_ip': sourceIp.toTfJson()};
}

/// The [SagemakerWorkteamIamPolicyConstraints.vpcSourceIp] choice: sets `vpc_source_ip`.
final class SagemakerWorkteamIamPolicyConstraintsVpcSourceIp
    extends SagemakerWorkteamIamPolicyConstraints {
  const SagemakerWorkteamIamPolicyConstraintsVpcSourceIp(this.vpcSourceIp);

  final SagemakerWorkteamVpcSourceIp vpcSourceIp;

  @internal
  @override
  String get blockKey => 'vpc_source_ip';

  @internal
  @override
  Map<String, Object?> encode() => {'vpc_source_ip': vpcSourceIp.toTfJson()};
}

/// `source_ip` — derived from the provider schema description.
extension type const SagemakerWorkteamSourceIp._(TfArg<String> _)
    implements TfArg<String> {
  SagemakerWorkteamSourceIp.variable(String name)
    : this._(TfArg.variable(name));
  SagemakerWorkteamSourceIp.expression(String template)
    : this._(TfArg.expression(template));
  const SagemakerWorkteamSourceIp.arg(TfArg<String> arg) : this._(arg);

  static const enabled = SagemakerWorkteamSourceIp._(TfArgLiteral('Enabled'));
  static const disabled = SagemakerWorkteamSourceIp._(TfArgLiteral('Disabled'));

  static const List<SagemakerWorkteamSourceIp> values = [enabled, disabled];
}

/// `vpc_source_ip` — derived from the provider schema description.
extension type const SagemakerWorkteamVpcSourceIp._(TfArg<String> _)
    implements TfArg<String> {
  SagemakerWorkteamVpcSourceIp.variable(String name)
    : this._(TfArg.variable(name));
  SagemakerWorkteamVpcSourceIp.expression(String template)
    : this._(TfArg.expression(template));
  const SagemakerWorkteamVpcSourceIp.arg(TfArg<String> arg) : this._(arg);

  static const enabled = SagemakerWorkteamVpcSourceIp._(
    TfArgLiteral('Enabled'),
  );
  static const disabled = SagemakerWorkteamVpcSourceIp._(
    TfArgLiteral('Disabled'),
  );

  static const List<SagemakerWorkteamVpcSourceIp> values = [enabled, disabled];
}

/// Factory wrapper for `aws_sagemaker_workteam`.
final class AwsSagemakerWorkteam extends Resource {
  AwsSagemakerWorkteam(
    super.localName, {
    required TfArg<String> description,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    RefTo<AwsSagemakerWorkforce>? workforceName,
    required TfArg<String> workteamName,
    required List<SagemakerWorkteamMemberDefinition> memberDefinition,
    SagemakerWorkteamNotificationConfiguration? notificationConfiguration,
    SagemakerWorkteamWorkerAccessConfiguration? workerAccessConfiguration,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': description,
           'region': ?region,
           'tags': ?tags,
           'workforce_name': ?workforceName?.encodeAs('id'),
           'workteam_name': workteamName,
           'member_definition': TfArg.literal([
             for (final e in memberDefinition) e.encode(),
           ]),
           if (notificationConfiguration != null)
             'notification_configuration': TfArg.literal(
               notificationConfiguration.encode(),
             ),
           if (workerAccessConfiguration != null)
             'worker_access_configuration': TfArg.literal(
               workerAccessConfiguration.encode(),
             ),
         },
       );

  static const String tfType = 'aws_sagemaker_workteam';

  @override
  Set<String> get sensitiveFields => _awsSagemakerWorkteamSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsSagemakerWorkteam>`.
  RefTo<AwsSagemakerWorkteam> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `subdomain` attribute.
  TfRef<String> get subdomain => TfRef.attribute<String>(this, 'subdomain');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `workforce_name` attribute.
  TfRef<String> get workforceName =>
      TfRef.attribute<String>(this, 'workforce_name');

  /// Reference to `workteam_name` attribute.
  TfRef<String> get workteamName =>
      TfRef.attribute<String>(this, 'workteam_name');
}
