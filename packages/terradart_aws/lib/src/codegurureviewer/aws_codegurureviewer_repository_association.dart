// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../codecommit/aws_codecommit_repository.dart'
    show AwsCodecommitRepository;
import '../kms/aws_kms_key.dart' show AwsKmsKey;
import '../s3/aws_s3_bucket.dart' show AwsS3Bucket;

/// Sensitive field paths for `aws_codegurureviewer_repository_association`.
const Set<String> _awsCodegurureviewerRepositoryAssociationSensitive =
    <String>{};

/// Typed helper for the `kms_key_details` block of
/// `aws_codegurureviewer_repository_association` (derived from provider schema).
@immutable
final class CodegurureviewerRepositoryAssociationKmsKeyDetails {
  const CodegurureviewerRepositoryAssociationKmsKeyDetails({
    this.encryptionOption,
    this.kmsKeyId,
  });

  final CodegurureviewerRepositoryAssociationEncryptionOption? encryptionOption;

  final RefTo<AwsKmsKey>? kmsKeyId;

  @internal
  Map<String, Object?> encode() => {
    'encryption_option': ?encryptionOption?.toTfJson(),
    'kms_key_id': ?kmsKeyId?.encodeAs('arn').toTfJson(),
  };
}

/// `encryption_option` — derived from the provider schema description.
extension type const CodegurureviewerRepositoryAssociationEncryptionOption._(
  TfArg<String> _
)
    implements TfArg<String> {
  CodegurureviewerRepositoryAssociationEncryptionOption.variable(String name)
    : this._(TfArg.variable(name));
  CodegurureviewerRepositoryAssociationEncryptionOption.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const CodegurureviewerRepositoryAssociationEncryptionOption.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const awsOwnedCmk =
      CodegurureviewerRepositoryAssociationEncryptionOption._(
        TfArgLiteral('AWS_OWNED_CMK'),
      );
  static const customerManagedCmk =
      CodegurureviewerRepositoryAssociationEncryptionOption._(
        TfArgLiteral('CUSTOMER_MANAGED_CMK'),
      );

  static const List<CodegurureviewerRepositoryAssociationEncryptionOption>
  values = [awsOwnedCmk, customerManagedCmk];
}

/// Typed helper for the `repository` block of
/// `aws_codegurureviewer_repository_association` (derived from provider schema).
@immutable
final class CodegurureviewerRepositoryAssociationRepository {
  const CodegurureviewerRepositoryAssociationRepository({
    this.bitbucket,
    this.codecommit,
    this.githubEnterpriseServer,
    this.s3Bucket,
  });

  final CodegurureviewerRepositoryAssociationBitbucket? bitbucket;

  final CodegurureviewerRepositoryAssociationCodecommit? codecommit;

  final CodegurureviewerRepositoryAssociationGithubEnterpriseServer?
  githubEnterpriseServer;

  final CodegurureviewerRepositoryAssociationS3Bucket? s3Bucket;

  @internal
  Map<String, Object?> encode() => {
    'bitbucket': ?bitbucket?.encode(),
    'codecommit': ?codecommit?.encode(),
    'github_enterprise_server': ?githubEnterpriseServer?.encode(),
    's3_bucket': ?s3Bucket?.encode(),
  };
}

/// Typed helper for the `repository.bitbucket` block of
/// `aws_codegurureviewer_repository_association` (derived from provider schema).
@immutable
final class CodegurureviewerRepositoryAssociationBitbucket {
  const CodegurureviewerRepositoryAssociationBitbucket({
    required this.connectionArn,
    required this.name,
    required this.owner,
  });

  final TfArg<String> connectionArn;

  final TfArg<String> name;

  final TfArg<String> owner;

  @internal
  Map<String, Object?> encode() => {
    'connection_arn': connectionArn.toTfJson(),
    'name': name.toTfJson(),
    'owner': owner.toTfJson(),
  };
}

/// Typed helper for the `repository.codecommit` block of
/// `aws_codegurureviewer_repository_association` (derived from provider schema).
@immutable
final class CodegurureviewerRepositoryAssociationCodecommit {
  const CodegurureviewerRepositoryAssociationCodecommit({required this.name});

  final RefTo<AwsCodecommitRepository> name;

  @internal
  Map<String, Object?> encode() => {
    'name': name.encodeAs('repository_name').toTfJson(),
  };
}

/// Typed helper for the `repository.github_enterprise_server` block of
/// `aws_codegurureviewer_repository_association` (derived from provider schema).
@immutable
final class CodegurureviewerRepositoryAssociationGithubEnterpriseServer {
  const CodegurureviewerRepositoryAssociationGithubEnterpriseServer({
    required this.connectionArn,
    required this.name,
    required this.owner,
  });

  final TfArg<String> connectionArn;

  final TfArg<String> name;

  final TfArg<String> owner;

  @internal
  Map<String, Object?> encode() => {
    'connection_arn': connectionArn.toTfJson(),
    'name': name.toTfJson(),
    'owner': owner.toTfJson(),
  };
}

/// Typed helper for the `repository.s3_bucket` block of
/// `aws_codegurureviewer_repository_association` (derived from provider schema).
@immutable
final class CodegurureviewerRepositoryAssociationS3Bucket {
  const CodegurureviewerRepositoryAssociationS3Bucket({
    required this.bucketName,
    required this.name,
  });

  final RefTo<AwsS3Bucket> bucketName;

  final TfArg<String> name;

  @internal
  Map<String, Object?> encode() => {
    'bucket_name': bucketName.encodeAs('id').toTfJson(),
    'name': name.toTfJson(),
  };
}

/// Factory wrapper for `aws_codegurureviewer_repository_association`.
final class AwsCodegurureviewerRepositoryAssociation extends Resource {
  AwsCodegurureviewerRepositoryAssociation(
    super.localName, {
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    CodegurureviewerRepositoryAssociationKmsKeyDetails? kmsKeyDetails,
    required CodegurureviewerRepositoryAssociationRepository repository,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'tags': ?tags,
           if (kmsKeyDetails != null)
             'kms_key_details': TfArg.literal(kmsKeyDetails.encode()),
           'repository': TfArg.literal(repository.encode()),
         },
       );

  static const String tfType = 'aws_codegurureviewer_repository_association';

  @override
  Set<String> get sensitiveFields =>
      _awsCodegurureviewerRepositoryAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsCodegurureviewerRepositoryAssociation>`.
  RefTo<AwsCodegurureviewerRepositoryAssociation> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `association_id` attribute.
  TfRef<String> get associationId =>
      TfRef.attribute<String>(this, 'association_id');

  /// Reference to `connection_arn` attribute.
  TfRef<String> get connectionArn =>
      TfRef.attribute<String>(this, 'connection_arn');

  /// Reference to `owner` attribute.
  TfRef<String> get owner => TfRef.attribute<String>(this, 'owner');

  /// Reference to `provider_type` attribute.
  TfRef<String> get providerType =>
      TfRef.attribute<String>(this, 'provider_type');

  /// Reference to `s3_repository_details` attribute.
  TfRef<List<Map<String, Object?>>> get s3RepositoryDetails =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        's3_repository_details',
      );

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `state_reason` attribute.
  TfRef<String> get stateReason =>
      TfRef.attribute<String>(this, 'state_reason');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
