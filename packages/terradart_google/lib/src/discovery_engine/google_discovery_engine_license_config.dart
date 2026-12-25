// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `google_discovery_engine_license_config`.
const Set<String> _googleDiscoveryEngineLicenseConfigSensitive = <String>{};

/// Discovery Engine License Config enum for `location`.
extension type const DiscoveryEngineLicenseConfigLocation._(TfArg<String> _)
    implements TfArg<String> {
  DiscoveryEngineLicenseConfigLocation.variable(String name)
    : this._(TfArg.variable(name));
  DiscoveryEngineLicenseConfigLocation.expression(String template)
    : this._(TfArg.expression(template));
  const DiscoveryEngineLicenseConfigLocation.arg(TfArg<String> arg)
    : this._(arg);

  static const global = DiscoveryEngineLicenseConfigLocation._(
    TfArgLiteral('global'),
  );
  static const us = DiscoveryEngineLicenseConfigLocation._(TfArgLiteral('us'));
  static const eu = DiscoveryEngineLicenseConfigLocation._(TfArgLiteral('eu'));

  static const List<DiscoveryEngineLicenseConfigLocation> values = [
    global,
    us,
    eu,
  ];
}

/// Discovery Engine License Config Subscription enum for `subscription_term`.
extension type const DiscoveryEngineLicenseConfigSubscriptionTerm._(
  TfArg<String> _
)
    implements TfArg<String> {
  DiscoveryEngineLicenseConfigSubscriptionTerm.variable(String name)
    : this._(TfArg.variable(name));
  DiscoveryEngineLicenseConfigSubscriptionTerm.expression(String template)
    : this._(TfArg.expression(template));
  const DiscoveryEngineLicenseConfigSubscriptionTerm.arg(TfArg<String> arg)
    : this._(arg);

  static const subscriptionTermUnspecified =
      DiscoveryEngineLicenseConfigSubscriptionTerm._(
        TfArgLiteral('SUBSCRIPTION_TERM_UNSPECIFIED'),
      );
  static const subscriptionTermOneMonth =
      DiscoveryEngineLicenseConfigSubscriptionTerm._(
        TfArgLiteral('SUBSCRIPTION_TERM_ONE_MONTH'),
      );
  static const subscriptionTermOneYear =
      DiscoveryEngineLicenseConfigSubscriptionTerm._(
        TfArgLiteral('SUBSCRIPTION_TERM_ONE_YEAR'),
      );
  static const subscriptionTermThreeYears =
      DiscoveryEngineLicenseConfigSubscriptionTerm._(
        TfArgLiteral('SUBSCRIPTION_TERM_THREE_YEARS'),
      );
  static const subscriptionTermThreeMonths =
      DiscoveryEngineLicenseConfigSubscriptionTerm._(
        TfArgLiteral('SUBSCRIPTION_TERM_THREE_MONTHS'),
      );
  static const subscriptionTermFourteenDays =
      DiscoveryEngineLicenseConfigSubscriptionTerm._(
        TfArgLiteral('SUBSCRIPTION_TERM_FOURTEEN_DAYS'),
      );
  static const subscriptionTermCustom =
      DiscoveryEngineLicenseConfigSubscriptionTerm._(
        TfArgLiteral('SUBSCRIPTION_TERM_CUSTOM'),
      );

  static const List<DiscoveryEngineLicenseConfigSubscriptionTerm> values = [
    subscriptionTermUnspecified,
    subscriptionTermOneMonth,
    subscriptionTermOneYear,
    subscriptionTermThreeYears,
    subscriptionTermThreeMonths,
    subscriptionTermFourteenDays,
    subscriptionTermCustom,
  ];
}

/// Discovery Engine License Config Subscription enum for `subscription_tier`.
extension type const DiscoveryEngineLicenseConfigSubscriptionTier._(
  TfArg<String> _
)
    implements TfArg<String> {
  DiscoveryEngineLicenseConfigSubscriptionTier.variable(String name)
    : this._(TfArg.variable(name));
  DiscoveryEngineLicenseConfigSubscriptionTier.expression(String template)
    : this._(TfArg.expression(template));
  const DiscoveryEngineLicenseConfigSubscriptionTier.arg(TfArg<String> arg)
    : this._(arg);

  static const subscriptionTierUnspecified =
      DiscoveryEngineLicenseConfigSubscriptionTier._(
        TfArgLiteral('SUBSCRIPTION_TIER_UNSPECIFIED'),
      );
  static const subscriptionTierSearch =
      DiscoveryEngineLicenseConfigSubscriptionTier._(
        TfArgLiteral('SUBSCRIPTION_TIER_SEARCH'),
      );
  static const subscriptionTierSearchAndAssistant =
      DiscoveryEngineLicenseConfigSubscriptionTier._(
        TfArgLiteral('SUBSCRIPTION_TIER_SEARCH_AND_ASSISTANT'),
      );
  static const subscriptionTierNotebookLm =
      DiscoveryEngineLicenseConfigSubscriptionTier._(
        TfArgLiteral('SUBSCRIPTION_TIER_NOTEBOOK_LM'),
      );
  static const subscriptionTierFrontlineWorker =
      DiscoveryEngineLicenseConfigSubscriptionTier._(
        TfArgLiteral('SUBSCRIPTION_TIER_FRONTLINE_WORKER'),
      );
  static const subscriptionTierAgentspaceStarter =
      DiscoveryEngineLicenseConfigSubscriptionTier._(
        TfArgLiteral('SUBSCRIPTION_TIER_AGENTSPACE_STARTER'),
      );
  static const subscriptionTierAgentspaceBusiness =
      DiscoveryEngineLicenseConfigSubscriptionTier._(
        TfArgLiteral('SUBSCRIPTION_TIER_AGENTSPACE_BUSINESS'),
      );
  static const subscriptionTierEnterprise =
      DiscoveryEngineLicenseConfigSubscriptionTier._(
        TfArgLiteral('SUBSCRIPTION_TIER_ENTERPRISE'),
      );
  static const subscriptionTierEdu =
      DiscoveryEngineLicenseConfigSubscriptionTier._(
        TfArgLiteral('SUBSCRIPTION_TIER_EDU'),
      );
  static const subscriptionTierEduPro =
      DiscoveryEngineLicenseConfigSubscriptionTier._(
        TfArgLiteral('SUBSCRIPTION_TIER_EDU_PRO'),
      );

  static const List<DiscoveryEngineLicenseConfigSubscriptionTier> values = [
    subscriptionTierUnspecified,
    subscriptionTierSearch,
    subscriptionTierSearchAndAssistant,
    subscriptionTierNotebookLm,
    subscriptionTierFrontlineWorker,
    subscriptionTierAgentspaceStarter,
    subscriptionTierAgentspaceBusiness,
    subscriptionTierEnterprise,
    subscriptionTierEdu,
    subscriptionTierEduPro,
  ];
}

/// Typed helper for the `end_date` block of
/// `google_discovery_engine_license_config` (derived from provider schema).
@immutable
final class DiscoveryEngineLicenseConfigEndDate {
  const DiscoveryEngineLicenseConfigEndDate({this.day, this.month, this.year});

  final TfArg<num>? day;

  final TfArg<num>? month;

  final TfArg<num>? year;

  @internal
  Map<String, Object?> encode() => {
    'day': ?day?.toTfJson(),
    'month': ?month?.toTfJson(),
    'year': ?year?.toTfJson(),
  };
}

/// Typed helper for the `start_date` block of
/// `google_discovery_engine_license_config` (derived from provider schema).
@immutable
final class DiscoveryEngineLicenseConfigStartDate {
  const DiscoveryEngineLicenseConfigStartDate({
    this.day,
    this.month,
    this.year,
  });

  final TfArg<num>? day;

  final TfArg<num>? month;

  final TfArg<num>? year;

  @internal
  Map<String, Object?> encode() => {
    'day': ?day?.toTfJson(),
    'month': ?month?.toTfJson(),
    'year': ?year?.toTfJson(),
  };
}

/// Factory wrapper for `google_discovery_engine_license_config`.
///
/// License Configuration.
///
/// Vertex AI Search / Gemini Enterprise **license config** — purchased
/// seat subscriptions (`license_count` × tier × term).
///
/// **Cost / apply:** gcp-cost: Vertex AI Search `74B1-77CF-C302` Gemini
/// Enterprise Standard monthly SKU `0532-C2F0-1DF0` **$35/seat·mo** (Plus
/// `4EDF-A125-F89E` **$60/mo**; Business `D03F-9D37-4753` **$25/mo**;
/// Frontline `C3B7-10E2-45EE` **$15/mo**; NotebookLM Enterprise
/// `BF82-0F2F-7FA3` **$9/mo**). billing-behavior: **existence / seat
/// subscription** — bills per [licenseCount] for the subscription term
/// while the config exists (same class of risk as License Manager /
/// Office SPLA). Magic Modules marks the resource `exclude_delete:
/// true` (Terraform cannot destroy it). Debt-only on
/// `terradart-validate`. **Never** wire into apply-smoke.
///
/// Project-level license-config creation is deprecated for Gemini
/// Enterprise upstream (MM sample `exclude_test: true`).
final class GoogleDiscoveryEngineLicenseConfig extends Resource {
  GoogleDiscoveryEngineLicenseConfig(
    super.localName, {
    required TfArg<String> licenseConfigId,
    required DiscoveryEngineLicenseConfigLocation location,
    required TfArg<num> licenseCount,
    required DiscoveryEngineLicenseConfigSubscriptionTier subscriptionTier,
    required DiscoveryEngineLicenseConfigSubscriptionTerm subscriptionTerm,
    required DiscoveryEngineLicenseConfigStartDate startDate,
    DiscoveryEngineLicenseConfigEndDate? endDate,
    TfArg<bool>? autoRenew,
    TfArg<bool>? freeTrial,
    TfArg<String>? lastUserUpdateTime,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'license_config_id': licenseConfigId,
           'location': location,
           'license_count': licenseCount,
           'subscription_tier': subscriptionTier,
           'subscription_term': subscriptionTerm,
           'start_date': TfArg.literal(startDate.encode()),
           if (endDate != null) 'end_date': TfArg.literal(endDate.encode()),
           'auto_renew': ?autoRenew,
           'free_trial': ?freeTrial,
           'last_user_update_time': ?lastUserUpdateTime,
           'project': ?project,
         },
       );

  static const String tfType = 'google_discovery_engine_license_config';

  @override
  Set<String> get sensitiveFields =>
      _googleDiscoveryEngineLicenseConfigSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleDiscoveryEngineLicenseConfig>`.
  RefTo<GoogleDiscoveryEngineLicenseConfig> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `auto_renew` attribute.
  TfRef<bool> get autoRenew => TfRef.attribute<bool>(this, 'auto_renew');

  /// Reference to `free_trial` attribute.
  TfRef<bool> get freeTrial => TfRef.attribute<bool>(this, 'free_trial');

  /// Reference to `last_user_update_time` attribute.
  TfRef<String> get lastUserUpdateTime =>
      TfRef.attribute<String>(this, 'last_user_update_time');

  /// Reference to `license_config_id` attribute.
  TfRef<String> get licenseConfigId =>
      TfRef.attribute<String>(this, 'license_config_id');

  /// Reference to `license_count` attribute.
  TfRef<num> get licenseCount => TfRef.attribute<num>(this, 'license_count');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `subscription_term` attribute.
  TfRef<String> get subscriptionTerm =>
      TfRef.attribute<String>(this, 'subscription_term');

  /// Reference to `subscription_tier` attribute.
  TfRef<String> get subscriptionTier =>
      TfRef.attribute<String>(this, 'subscription_tier');
}
