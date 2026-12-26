// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_zero_trust_casb_integration`.
const Set<String> _cloudflareZeroTrustCasbIntegrationSensitive = <String>{
  'anthropic.anthropic_admin_api_key.api_key',
  'anthropic.anthropic_compliance_api_key.compliance_api_key',
  'anthropic.anthropic_workspace_api_key.api_key',
  'google_cloud_platform.google_cloud_platform_service_account.service_account_key_json',
  'google_workspace.google_domain_wide_delegation_service_account.service_account_key_json',
  'openai.chatgpt_compliance_api_key.admin_api_key',
  'openai.chatgpt_compliance_api_key.compliance_api_key',
  'openai.chatgpt_compliance_api_key.project_api_key',
  'openai.chatgpt_standard_api_key.admin_api_key',
  'openai.chatgpt_standard_api_key.project_api_key',
};

/// Zero Trust Casb Integration Use enum for `use_cases`.
extension type const ZeroTrustCasbIntegrationUseCases._(TfArg<String> _)
    implements TfArg<String> {
  ZeroTrustCasbIntegrationUseCases.variable(String name)
    : this._(TfArg.variable(name));
  ZeroTrustCasbIntegrationUseCases.expression(String template)
    : this._(TfArg.expression(template));
  const ZeroTrustCasbIntegrationUseCases.arg(TfArg<String> arg) : this._(arg);
  ZeroTrustCasbIntegrationUseCases.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const casb = ZeroTrustCasbIntegrationUseCases._(TfArgLiteral('casb'));
  static const ces = ZeroTrustCasbIntegrationUseCases._(TfArgLiteral('ces'));
  static const autoRemediation = ZeroTrustCasbIntegrationUseCases._(
    TfArgLiteral('auto_remediation'),
  );

  static const List<ZeroTrustCasbIntegrationUseCases> values = [
    casb,
    ces,
    autoRemediation,
  ];
}

/// Exactly one of `anthropic`, `aws`, `box`, `google_cloud_platform`, `google_workspace`, `openai` on `cloudflare_zero_trust_casb_integration`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.anthropic(...)`.
sealed class ZeroTrustCasbIntegrationVendor {
  const ZeroTrustCasbIntegrationVendor();

  /// Sets `anthropic`.
  const factory ZeroTrustCasbIntegrationVendor.anthropic(
    ZeroTrustCasbIntegrationAnthropic anthropic,
  ) = ZeroTrustCasbIntegrationVendorAnthropic;

  /// Sets `aws`.
  const factory ZeroTrustCasbIntegrationVendor.aws(
    ZeroTrustCasbIntegrationAws aws,
  ) = ZeroTrustCasbIntegrationVendorAws;

  /// Sets `box`.
  const factory ZeroTrustCasbIntegrationVendor.box(
    ZeroTrustCasbIntegrationBox box,
  ) = ZeroTrustCasbIntegrationVendorBox;

  /// Sets `google_cloud_platform`.
  const factory ZeroTrustCasbIntegrationVendor.googleCloudPlatform(
    ZeroTrustCasbIntegrationGoogleCloudPlatform googleCloudPlatform,
  ) = ZeroTrustCasbIntegrationVendorGoogleCloudPlatform;

  /// Sets `google_workspace`.
  const factory ZeroTrustCasbIntegrationVendor.googleWorkspace(
    ZeroTrustCasbIntegrationGoogleWorkspace googleWorkspace,
  ) = ZeroTrustCasbIntegrationVendorGoogleWorkspace;

  /// Sets `openai`.
  const factory ZeroTrustCasbIntegrationVendor.openai(
    ZeroTrustCasbIntegrationOpenai openai,
  ) = ZeroTrustCasbIntegrationVendorOpenai;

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

/// The [ZeroTrustCasbIntegrationVendor.anthropic] choice: sets `anthropic`.
final class ZeroTrustCasbIntegrationVendorAnthropic
    extends ZeroTrustCasbIntegrationVendor {
  const ZeroTrustCasbIntegrationVendorAnthropic(this.anthropic);

  final ZeroTrustCasbIntegrationAnthropic anthropic;

  @internal
  @override
  String get blockKey => 'anthropic';

  @internal
  @override
  Map<String, Object?> encode() => {'anthropic': anthropic.encode()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'anthropic': TfArg.literal(anthropic.encode()),
  };
}

/// The [ZeroTrustCasbIntegrationVendor.aws] choice: sets `aws`.
final class ZeroTrustCasbIntegrationVendorAws
    extends ZeroTrustCasbIntegrationVendor {
  const ZeroTrustCasbIntegrationVendorAws(this.aws);

  final ZeroTrustCasbIntegrationAws aws;

  @internal
  @override
  String get blockKey => 'aws';

  @internal
  @override
  Map<String, Object?> encode() => {'aws': aws.encode()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'aws': TfArg.literal(aws.encode()),
  };
}

/// The [ZeroTrustCasbIntegrationVendor.box] choice: sets `box`.
final class ZeroTrustCasbIntegrationVendorBox
    extends ZeroTrustCasbIntegrationVendor {
  const ZeroTrustCasbIntegrationVendorBox(this.box);

  final ZeroTrustCasbIntegrationBox box;

  @internal
  @override
  String get blockKey => 'box';

  @internal
  @override
  Map<String, Object?> encode() => {'box': box.encode()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'box': TfArg.literal(box.encode()),
  };
}

/// The [ZeroTrustCasbIntegrationVendor.googleCloudPlatform] choice: sets `google_cloud_platform`.
final class ZeroTrustCasbIntegrationVendorGoogleCloudPlatform
    extends ZeroTrustCasbIntegrationVendor {
  const ZeroTrustCasbIntegrationVendorGoogleCloudPlatform(
    this.googleCloudPlatform,
  );

  final ZeroTrustCasbIntegrationGoogleCloudPlatform googleCloudPlatform;

  @internal
  @override
  String get blockKey => 'google_cloud_platform';

  @internal
  @override
  Map<String, Object?> encode() => {
    'google_cloud_platform': googleCloudPlatform.encode(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'google_cloud_platform': TfArg.literal(googleCloudPlatform.encode()),
  };
}

/// The [ZeroTrustCasbIntegrationVendor.googleWorkspace] choice: sets `google_workspace`.
final class ZeroTrustCasbIntegrationVendorGoogleWorkspace
    extends ZeroTrustCasbIntegrationVendor {
  const ZeroTrustCasbIntegrationVendorGoogleWorkspace(this.googleWorkspace);

  final ZeroTrustCasbIntegrationGoogleWorkspace googleWorkspace;

  @internal
  @override
  String get blockKey => 'google_workspace';

  @internal
  @override
  Map<String, Object?> encode() => {
    'google_workspace': googleWorkspace.encode(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'google_workspace': TfArg.literal(googleWorkspace.encode()),
  };
}

/// The [ZeroTrustCasbIntegrationVendor.openai] choice: sets `openai`.
final class ZeroTrustCasbIntegrationVendorOpenai
    extends ZeroTrustCasbIntegrationVendor {
  const ZeroTrustCasbIntegrationVendorOpenai(this.openai);

  final ZeroTrustCasbIntegrationOpenai openai;

  @internal
  @override
  String get blockKey => 'openai';

  @internal
  @override
  Map<String, Object?> encode() => {'openai': openai.encode()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'openai': TfArg.literal(openai.encode()),
  };
}

/// Exactly one of `anthropic_admin_api_key`, `anthropic_compliance_api_key`, `anthropic_workspace_api_key` on the `anthropic` block of `cloudflare_zero_trust_casb_integration`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.anthropicAdminApiKey(...)`.
sealed class ZeroTrustCasbIntegrationAnthropic {
  const ZeroTrustCasbIntegrationAnthropic();

  /// Sets `anthropic_admin_api_key`.
  const factory ZeroTrustCasbIntegrationAnthropic.anthropicAdminApiKey(
    ZeroTrustCasbIntegrationAnthropicAdminApiKey anthropicAdminApiKey,
  ) = ZeroTrustCasbIntegrationAnthropicAdminApiKeyChoice;

  /// Sets `anthropic_compliance_api_key`.
  const factory ZeroTrustCasbIntegrationAnthropic.anthropicComplianceApiKey(
    ZeroTrustCasbIntegrationAnthropicComplianceApiKey anthropicComplianceApiKey,
  ) = ZeroTrustCasbIntegrationAnthropicComplianceApiKeyChoice;

  /// Sets `anthropic_workspace_api_key`.
  const factory ZeroTrustCasbIntegrationAnthropic.anthropicWorkspaceApiKey(
    ZeroTrustCasbIntegrationAnthropicWorkspaceApiKey anthropicWorkspaceApiKey,
  ) = ZeroTrustCasbIntegrationAnthropicWorkspaceApiKeyChoice;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [ZeroTrustCasbIntegrationAnthropic.anthropicAdminApiKey] choice: sets `anthropic_admin_api_key`.
final class ZeroTrustCasbIntegrationAnthropicAdminApiKeyChoice
    extends ZeroTrustCasbIntegrationAnthropic {
  const ZeroTrustCasbIntegrationAnthropicAdminApiKeyChoice(
    this.anthropicAdminApiKey,
  );

  final ZeroTrustCasbIntegrationAnthropicAdminApiKey anthropicAdminApiKey;

  @internal
  @override
  String get blockKey => 'anthropic_admin_api_key';

  @internal
  @override
  Map<String, Object?> encode() => {
    'anthropic_admin_api_key': anthropicAdminApiKey.encode(),
  };
}

/// The [ZeroTrustCasbIntegrationAnthropic.anthropicComplianceApiKey] choice: sets `anthropic_compliance_api_key`.
final class ZeroTrustCasbIntegrationAnthropicComplianceApiKeyChoice
    extends ZeroTrustCasbIntegrationAnthropic {
  const ZeroTrustCasbIntegrationAnthropicComplianceApiKeyChoice(
    this.anthropicComplianceApiKey,
  );

  final ZeroTrustCasbIntegrationAnthropicComplianceApiKey
  anthropicComplianceApiKey;

  @internal
  @override
  String get blockKey => 'anthropic_compliance_api_key';

  @internal
  @override
  Map<String, Object?> encode() => {
    'anthropic_compliance_api_key': anthropicComplianceApiKey.encode(),
  };
}

/// The [ZeroTrustCasbIntegrationAnthropic.anthropicWorkspaceApiKey] choice: sets `anthropic_workspace_api_key`.
final class ZeroTrustCasbIntegrationAnthropicWorkspaceApiKeyChoice
    extends ZeroTrustCasbIntegrationAnthropic {
  const ZeroTrustCasbIntegrationAnthropicWorkspaceApiKeyChoice(
    this.anthropicWorkspaceApiKey,
  );

  final ZeroTrustCasbIntegrationAnthropicWorkspaceApiKey
  anthropicWorkspaceApiKey;

  @internal
  @override
  String get blockKey => 'anthropic_workspace_api_key';

  @internal
  @override
  Map<String, Object?> encode() => {
    'anthropic_workspace_api_key': anthropicWorkspaceApiKey.encode(),
  };
}

/// Typed helper for the `anthropic.anthropic_admin_api_key` block of
/// `cloudflare_zero_trust_casb_integration` (derived from provider schema).
@immutable
final class ZeroTrustCasbIntegrationAnthropicAdminApiKey {
  const ZeroTrustCasbIntegrationAnthropicAdminApiKey({
    required this.apiKey,
    this.tenantId,
  });

  final Sensitive<String> apiKey;

  final TfArg<String>? tenantId;

  @internal
  Map<String, Object?> encode() => {
    'api_key': apiKey.toTfJson(),
    'tenant_id': ?tenantId?.toTfJson(),
  };
}

/// Typed helper for the `anthropic.anthropic_compliance_api_key` block of
/// `cloudflare_zero_trust_casb_integration` (derived from provider schema).
@immutable
final class ZeroTrustCasbIntegrationAnthropicComplianceApiKey {
  const ZeroTrustCasbIntegrationAnthropicComplianceApiKey({
    required this.complianceApiKey,
    this.tenantId,
  });

  final Sensitive<String> complianceApiKey;

  final TfArg<String>? tenantId;

  @internal
  Map<String, Object?> encode() => {
    'compliance_api_key': complianceApiKey.toTfJson(),
    'tenant_id': ?tenantId?.toTfJson(),
  };
}

/// Typed helper for the `anthropic.anthropic_workspace_api_key` block of
/// `cloudflare_zero_trust_casb_integration` (derived from provider schema).
@immutable
final class ZeroTrustCasbIntegrationAnthropicWorkspaceApiKey {
  const ZeroTrustCasbIntegrationAnthropicWorkspaceApiKey({
    required this.apiKey,
    required this.tenantId,
  });

  final Sensitive<String> apiKey;

  final TfArg<String> tenantId;

  @internal
  Map<String, Object?> encode() => {
    'api_key': apiKey.toTfJson(),
    'tenant_id': tenantId.toTfJson(),
  };
}

/// Typed helper for the `aws` block of
/// `cloudflare_zero_trust_casb_integration` (derived from provider schema).
@immutable
final class ZeroTrustCasbIntegrationAws {
  const ZeroTrustCasbIntegrationAws({this.awsIamRole});

  final ZeroTrustCasbIntegrationAwsIamRole? awsIamRole;

  @internal
  Map<String, Object?> encode() => {'aws_iam_role': ?awsIamRole?.encode()};
}

/// Typed helper for the `aws.aws_iam_role` block of
/// `cloudflare_zero_trust_casb_integration` (derived from provider schema).
@immutable
final class ZeroTrustCasbIntegrationAwsIamRole {
  const ZeroTrustCasbIntegrationAwsIamRole({
    required this.externalId,
    required this.roleArn,
  });

  final TfArg<String> externalId;

  final TfArg<String> roleArn;

  @internal
  Map<String, Object?> encode() => {
    'external_id': externalId.toTfJson(),
    'role_arn': roleArn.toTfJson(),
  };
}

/// Typed helper for the `box` block of
/// `cloudflare_zero_trust_casb_integration` (derived from provider schema).
@immutable
final class ZeroTrustCasbIntegrationBox {
  const ZeroTrustCasbIntegrationBox({this.boxServerAuthentication});

  final ZeroTrustCasbIntegrationBoxServerAuthentication?
  boxServerAuthentication;

  @internal
  Map<String, Object?> encode() => {
    'box_server_authentication': ?boxServerAuthentication?.encode(),
  };
}

/// Typed helper for the `box.box_server_authentication` block of
/// `cloudflare_zero_trust_casb_integration` (derived from provider schema).
@immutable
final class ZeroTrustCasbIntegrationBoxServerAuthentication {
  const ZeroTrustCasbIntegrationBoxServerAuthentication({
    required this.enterpriseId,
  });

  final TfArg<String> enterpriseId;

  @internal
  Map<String, Object?> encode() => {'enterprise_id': enterpriseId.toTfJson()};
}

/// Typed helper for the `google_cloud_platform` block of
/// `cloudflare_zero_trust_casb_integration` (derived from provider schema).
@immutable
final class ZeroTrustCasbIntegrationGoogleCloudPlatform {
  const ZeroTrustCasbIntegrationGoogleCloudPlatform({
    this.googleCloudPlatformServiceAccount,
  });

  final ZeroTrustCasbIntegrationGoogleCloudPlatformServiceAccount?
  googleCloudPlatformServiceAccount;

  @internal
  Map<String, Object?> encode() => {
    'google_cloud_platform_service_account': ?googleCloudPlatformServiceAccount
        ?.encode(),
  };
}

/// Typed helper for the `google_cloud_platform.google_cloud_platform_service_account` block of
/// `cloudflare_zero_trust_casb_integration` (derived from provider schema).
@immutable
final class ZeroTrustCasbIntegrationGoogleCloudPlatformServiceAccount {
  const ZeroTrustCasbIntegrationGoogleCloudPlatformServiceAccount({
    required this.serviceAccountKeyJson,
  });

  final Sensitive<String> serviceAccountKeyJson;

  @internal
  Map<String, Object?> encode() => {
    'service_account_key_json': serviceAccountKeyJson.toTfJson(),
  };
}

/// Typed helper for the `google_workspace` block of
/// `cloudflare_zero_trust_casb_integration` (derived from provider schema).
@immutable
final class ZeroTrustCasbIntegrationGoogleWorkspace {
  const ZeroTrustCasbIntegrationGoogleWorkspace({
    this.googleDomainWideDelegationServiceAccount,
  });

  final ZeroTrustCasbIntegrationGoogleDomainWideDelegationServiceAccount?
  googleDomainWideDelegationServiceAccount;

  @internal
  Map<String, Object?> encode() => {
    'google_domain_wide_delegation_service_account':
        ?googleDomainWideDelegationServiceAccount?.encode(),
  };
}

/// Typed helper for the `google_workspace.google_domain_wide_delegation_service_account` block of
/// `cloudflare_zero_trust_casb_integration` (derived from provider schema).
@immutable
final class ZeroTrustCasbIntegrationGoogleDomainWideDelegationServiceAccount {
  const ZeroTrustCasbIntegrationGoogleDomainWideDelegationServiceAccount({
    required this.administratorEmail,
    required this.serviceAccountKeyJson,
  });

  final TfArg<String> administratorEmail;

  final Sensitive<String> serviceAccountKeyJson;

  @internal
  Map<String, Object?> encode() => {
    'administrator_email': administratorEmail.toTfJson(),
    'service_account_key_json': serviceAccountKeyJson.toTfJson(),
  };
}

/// Exactly one of `chatgpt_compliance_api_key`, `chatgpt_standard_api_key` on the `openai` block of `cloudflare_zero_trust_casb_integration`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.chatgptComplianceApiKey(...)`.
sealed class ZeroTrustCasbIntegrationOpenai {
  const ZeroTrustCasbIntegrationOpenai();

  /// Sets `chatgpt_compliance_api_key`.
  const factory ZeroTrustCasbIntegrationOpenai.chatgptComplianceApiKey(
    ZeroTrustCasbIntegrationChatgptComplianceApiKey chatgptComplianceApiKey,
  ) = ZeroTrustCasbIntegrationOpenaiChatgptComplianceApiKey;

  /// Sets `chatgpt_standard_api_key`.
  const factory ZeroTrustCasbIntegrationOpenai.chatgptStandardApiKey(
    ZeroTrustCasbIntegrationChatgptStandardApiKey chatgptStandardApiKey,
  ) = ZeroTrustCasbIntegrationOpenaiChatgptStandardApiKey;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [ZeroTrustCasbIntegrationOpenai.chatgptComplianceApiKey] choice: sets `chatgpt_compliance_api_key`.
final class ZeroTrustCasbIntegrationOpenaiChatgptComplianceApiKey
    extends ZeroTrustCasbIntegrationOpenai {
  const ZeroTrustCasbIntegrationOpenaiChatgptComplianceApiKey(
    this.chatgptComplianceApiKey,
  );

  final ZeroTrustCasbIntegrationChatgptComplianceApiKey chatgptComplianceApiKey;

  @internal
  @override
  String get blockKey => 'chatgpt_compliance_api_key';

  @internal
  @override
  Map<String, Object?> encode() => {
    'chatgpt_compliance_api_key': chatgptComplianceApiKey.encode(),
  };
}

/// The [ZeroTrustCasbIntegrationOpenai.chatgptStandardApiKey] choice: sets `chatgpt_standard_api_key`.
final class ZeroTrustCasbIntegrationOpenaiChatgptStandardApiKey
    extends ZeroTrustCasbIntegrationOpenai {
  const ZeroTrustCasbIntegrationOpenaiChatgptStandardApiKey(
    this.chatgptStandardApiKey,
  );

  final ZeroTrustCasbIntegrationChatgptStandardApiKey chatgptStandardApiKey;

  @internal
  @override
  String get blockKey => 'chatgpt_standard_api_key';

  @internal
  @override
  Map<String, Object?> encode() => {
    'chatgpt_standard_api_key': chatgptStandardApiKey.encode(),
  };
}

/// Typed helper for the `openai.chatgpt_compliance_api_key` block of
/// `cloudflare_zero_trust_casb_integration` (derived from provider schema).
@immutable
final class ZeroTrustCasbIntegrationChatgptComplianceApiKey {
  const ZeroTrustCasbIntegrationChatgptComplianceApiKey({
    required this.adminApiKey,
    required this.complianceApiKey,
    required this.organizationId,
    this.projectApiKey,
    this.projectId,
    required this.workspaceId,
  });

  final Sensitive<String> adminApiKey;

  final Sensitive<String> complianceApiKey;

  final TfArg<String> organizationId;

  final Sensitive<String>? projectApiKey;

  final TfArg<String>? projectId;

  final TfArg<String> workspaceId;

  @internal
  Map<String, Object?> encode() => {
    'admin_api_key': adminApiKey.toTfJson(),
    'compliance_api_key': complianceApiKey.toTfJson(),
    'organization_id': organizationId.toTfJson(),
    'project_api_key': ?projectApiKey?.toTfJson(),
    'project_id': ?projectId?.toTfJson(),
    'workspace_id': workspaceId.toTfJson(),
  };
}

/// Typed helper for the `openai.chatgpt_standard_api_key` block of
/// `cloudflare_zero_trust_casb_integration` (derived from provider schema).
@immutable
final class ZeroTrustCasbIntegrationChatgptStandardApiKey {
  const ZeroTrustCasbIntegrationChatgptStandardApiKey({
    required this.adminApiKey,
    required this.organizationId,
    this.projectApiKey,
    this.projectId,
  });

  final Sensitive<String> adminApiKey;

  final TfArg<String> organizationId;

  final Sensitive<String>? projectApiKey;

  final TfArg<String>? projectId;

  @internal
  Map<String, Object?> encode() => {
    'admin_api_key': adminApiKey.toTfJson(),
    'organization_id': organizationId.toTfJson(),
    'project_api_key': ?projectApiKey?.toTfJson(),
    'project_id': ?projectId?.toTfJson(),
  };
}

/// Factory wrapper for `cloudflare_zero_trust_casb_integration`.
///
/// Creates and manages a CASB integration. Exactly one vendor and exactly one
/// authentication method must be configured.
///
/// Changing the vendor or the authentication method replaces the integration.
/// The keys inside a vendor are write-only and stay out of Terraform state; the
/// provider notices a changed key through a digest.
final class CloudflareZeroTrustCasbIntegration extends Resource {
  CloudflareZeroTrustCasbIntegration(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required TfArg<String> name,
    required ZeroTrustCasbIntegrationVendor vendor,
    required TfArg<bool> paused,
    List<ZeroTrustCasbIntegrationUseCases>? useCases,
    TfArg<List<String>>? permissions,
    TfArg<List<String>>? dlpProfiles,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'name': name,
           ...vendor.argMap,
           'paused': paused,
           'use_cases': ?useCases?.encode(),
           'permissions': ?permissions,
           'dlp_profiles': ?dlpProfiles,
         },
       );

  static const String tfType = 'cloudflare_zero_trust_casb_integration';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustCasbIntegrationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareZeroTrustCasbIntegration>`.
  RefTo<CloudflareZeroTrustCasbIntegration> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `secrets_digest` attribute.
  TfRef<String> get secretsDigest =>
      TfRef.attribute<String>(this, 'secrets_digest');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `dlp_profiles` attribute.
  TfRef<List<String>> get dlpProfiles =>
      TfRef.attribute<List<String>>(this, 'dlp_profiles');

  /// Reference to `paused` attribute.
  TfRef<bool> get paused => TfRef.attribute<bool>(this, 'paused');

  /// Reference to `permissions` attribute.
  TfRef<List<String>> get permissions =>
      TfRef.attribute<List<String>>(this, 'permissions');

  /// Reference to `use_cases` attribute.
  TfRef<List<String>> get useCases =>
      TfRef.attribute<List<String>>(this, 'use_cases');
}
