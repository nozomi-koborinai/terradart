// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `google_bigquery_capacity_commitment`.
const Set<String> _googleBigqueryCapacityCommitmentSensitive = <String>{};

// ===========================================================================
// Enums
// ===========================================================================
//
// The provider schema does not enumerate values for `plan`,
// `renewal_plan`, or `edition`; it stores them as free-form strings
// and points to the BigQuery Reservations API for the authoritative
// list. The enums below capture the documented values at the time of
// curation. New plans / editions ship as the BigQuery product
// evolves; callers can fall back to bypassing the enum (string-typed
// override) until this wrapper is regenerated.

/// Commitment plan for
/// `google_bigquery_capacity_commitment.plan`. Pinned to the values
/// documented by the BigQuery Reservations API (CommitmentPlan):
/// `FLEX`, `TRIAL`, `MONTHLY`, `ANNUAL`, `THREE_YEAR`. Schema does
/// not enumerate explicitly — see the field description for the
/// authoritative link.
extension type const BigqueryCapacityCommitmentPlan._(TfArg<String> _)
    implements TfArg<String> {
  BigqueryCapacityCommitmentPlan.variable(String name)
    : this._(TfArg.variable(name));
  BigqueryCapacityCommitmentPlan.expression(String template)
    : this._(TfArg.expression(template));
  const BigqueryCapacityCommitmentPlan.arg(TfArg<String> arg) : this._(arg);

  static const flex = BigqueryCapacityCommitmentPlan._(TfArgLiteral('FLEX'));
  static const trial = BigqueryCapacityCommitmentPlan._(TfArgLiteral('TRIAL'));
  static const monthly = BigqueryCapacityCommitmentPlan._(
    TfArgLiteral('MONTHLY'),
  );
  static const annual = BigqueryCapacityCommitmentPlan._(
    TfArgLiteral('ANNUAL'),
  );
  static const threeYear = BigqueryCapacityCommitmentPlan._(
    TfArgLiteral('THREE_YEAR'),
  );
  static const flexFlatRate = BigqueryCapacityCommitmentPlan._(
    TfArgLiteral('FLEX_FLAT_RATE'),
  );
  static const monthlyFlatRate = BigqueryCapacityCommitmentPlan._(
    TfArgLiteral('MONTHLY_FLAT_RATE'),
  );
  static const annualFlatRate = BigqueryCapacityCommitmentPlan._(
    TfArgLiteral('ANNUAL_FLAT_RATE'),
  );
  static const none = BigqueryCapacityCommitmentPlan._(TfArgLiteral('NONE'));

  static const List<BigqueryCapacityCommitmentPlan> values = [
    flex,
    trial,
    monthly,
    annual,
    threeYear,
    flexFlatRate,
    monthlyFlatRate,
    annualFlatRate,
    none,
  ];
}

/// Renewal plan applied when the current commitment term ends.
/// Documented values: `NONE` (no renewal — commitment lapses),
/// `FLEX`, `MONTHLY`, `ANNUAL`, `THREE_YEAR`. (`TRIAL` is a
/// commitment-creation-only plan and is not a valid renewal target.)
extension type const BigqueryCapacityCommitmentRenewalPlan._(TfArg<String> _)
    implements TfArg<String> {
  BigqueryCapacityCommitmentRenewalPlan.variable(String name)
    : this._(TfArg.variable(name));
  BigqueryCapacityCommitmentRenewalPlan.expression(String template)
    : this._(TfArg.expression(template));
  const BigqueryCapacityCommitmentRenewalPlan.arg(TfArg<String> arg)
    : this._(arg);

  static const none = BigqueryCapacityCommitmentRenewalPlan._(
    TfArgLiteral('NONE'),
  );
  static const flex = BigqueryCapacityCommitmentRenewalPlan._(
    TfArgLiteral('FLEX'),
  );
  static const monthly = BigqueryCapacityCommitmentRenewalPlan._(
    TfArgLiteral('MONTHLY'),
  );
  static const annual = BigqueryCapacityCommitmentRenewalPlan._(
    TfArgLiteral('ANNUAL'),
  );
  static const threeYear = BigqueryCapacityCommitmentRenewalPlan._(
    TfArgLiteral('THREE_YEAR'),
  );
  static const flexFlatRate = BigqueryCapacityCommitmentRenewalPlan._(
    TfArgLiteral('FLEX_FLAT_RATE'),
  );
  static const trial = BigqueryCapacityCommitmentRenewalPlan._(
    TfArgLiteral('TRIAL'),
  );
  static const monthlyFlatRate = BigqueryCapacityCommitmentRenewalPlan._(
    TfArgLiteral('MONTHLY_FLAT_RATE'),
  );
  static const annualFlatRate = BigqueryCapacityCommitmentRenewalPlan._(
    TfArgLiteral('ANNUAL_FLAT_RATE'),
  );

  static const List<BigqueryCapacityCommitmentRenewalPlan> values = [
    none,
    flex,
    monthly,
    annual,
    threeYear,
    flexFlatRate,
    trial,
    monthlyFlatRate,
    annualFlatRate,
  ];
}

/// BigQuery edition for
/// `google_bigquery_capacity_commitment.edition`. Determines feature
/// set and per-slot pricing. Documented values: `STANDARD`,
/// `ENTERPRISE`, `ENTERPRISE_PLUS`. Distinct Dart type from
/// `BigqueryReservationEdition` even though both wrap the same GCP
/// enum — keeping resource-scoped naming avoids cross-resource
/// coupling.
extension type const BigqueryCapacityCommitmentEdition._(TfArg<String> _)
    implements TfArg<String> {
  BigqueryCapacityCommitmentEdition.variable(String name)
    : this._(TfArg.variable(name));
  BigqueryCapacityCommitmentEdition.expression(String template)
    : this._(TfArg.expression(template));
  const BigqueryCapacityCommitmentEdition.arg(TfArg<String> arg) : this._(arg);

  static const standard = BigqueryCapacityCommitmentEdition._(
    TfArgLiteral('STANDARD'),
  );
  static const enterprise = BigqueryCapacityCommitmentEdition._(
    TfArgLiteral('ENTERPRISE'),
  );
  static const enterprisePlus = BigqueryCapacityCommitmentEdition._(
    TfArgLiteral('ENTERPRISE_PLUS'),
  );

  static const List<BigqueryCapacityCommitmentEdition> values = [
    standard,
    enterprise,
    enterprisePlus,
  ];
}

// ===========================================================================
// Factory
// ===========================================================================

/// Factory wrapper for `google_bigquery_capacity_commitment`.
///
/// Capacity commitment is a way to purchase compute capacity for BigQuery jobs
/// (in the form of slots) with some committed period of usage. Annual
/// commitments renew by default. Commitments can be removed after their
/// commitment end time passes.
///
/// In order to remove annual commitment, its plan needs to be changed to
/// monthly or flex first.
///
/// Commitments are sliced into [GoogleBigqueryReservation] buckets via
/// `google_bigquery_reservation`, which are then bound to projects /
/// folders / orgs via `google_bigquery_reservation_assignment`. The
/// [plan] determines the commitment term; [renewalPlan] picks what the
/// commitment converts to when the term ends. [edition] selects the
/// BigQuery feature tier (`STANDARD` / `ENTERPRISE` / `ENTERPRISE_PLUS`).
///
/// Required identity:
/// - [localName]: Terraform local name (the address segment after
///   `google_bigquery_capacity_commitment.`).
/// - `capacityCommitmentId`: human-readable commitment ID. Lowercase
///   alphanumeric + dashes; first and last char must not be a dash;
///   max 64 chars. (Terraform schema marks this `optional` and will
///   auto-generate when omitted, but the wrapper requires it for
///   predictable Terraform addresses.) Not preserved across splits or
///   merges of the commitment.
/// - `plan`: commitment term — pick the longest plan you intend to
///   honor (cancellation rules vary by plan).
/// - `slotCount`: number of slots in this commitment.
///
/// Example:
/// ```dart
/// final yearly = GoogleBigqueryCapacityCommitment(
///   'yearly',
///   capacityCommitmentId: TfArg.literal('yearly-1k'),
///   location: TfArg.literal('US'),
///   slotCount: TfArg.literal(1000),
///   plan: BigqueryCapacityCommitmentPlan.annual,
///   renewalPlan: BigqueryCapacityCommitmentRenewalPlan.annual,
///   edition: BigqueryCapacityCommitmentEdition.enterprise,
/// );
/// ```
final class GoogleBigqueryCapacityCommitment extends Resource {
  GoogleBigqueryCapacityCommitment(
    super.localName, {
    required TfArg<String> capacityCommitmentId,
    TfArg<String>? location,
    required TfArg<num> slotCount,
    required BigqueryCapacityCommitmentPlan plan,
    BigqueryCapacityCommitmentRenewalPlan? renewalPlan,
    BigqueryCapacityCommitmentEdition? edition,
    TfArg<String>? enforceSingleAdminProjectPerOrg,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'capacity_commitment_id': capacityCommitmentId,
           'location': ?location,
           'slot_count': slotCount,
           'plan': plan,
           'renewal_plan': ?renewalPlan,
           'edition': ?edition,
           'enforce_single_admin_project_per_org':
               ?enforceSingleAdminProjectPerOrg,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_bigquery_capacity_commitment';

  @override
  Set<String> get sensitiveFields => _googleBigqueryCapacityCommitmentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleBigqueryCapacityCommitment>`.
  RefTo<GoogleBigqueryCapacityCommitment> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `commitment_end_time` attribute.
  TfRef<String> get commitmentEndTime =>
      TfRef.attribute<String>(this, 'commitment_end_time');

  /// Reference to `commitment_start_time` attribute.
  TfRef<String> get commitmentStartTime =>
      TfRef.attribute<String>(this, 'commitment_start_time');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `capacity_commitment_id` attribute.
  TfRef<String> get capacityCommitmentId =>
      TfRef.attribute<String>(this, 'capacity_commitment_id');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `edition` attribute.
  TfRef<String> get edition => TfRef.attribute<String>(this, 'edition');

  /// Reference to `enforce_single_admin_project_per_org` attribute.
  TfRef<String> get enforceSingleAdminProjectPerOrg =>
      TfRef.attribute<String>(this, 'enforce_single_admin_project_per_org');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `plan` attribute.
  TfRef<String> get plan => TfRef.attribute<String>(this, 'plan');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `renewal_plan` attribute.
  TfRef<String> get renewalPlan =>
      TfRef.attribute<String>(this, 'renewal_plan');

  /// Reference to `slot_count` attribute.
  TfRef<num> get slotCount => TfRef.attribute<num>(this, 'slot_count');
}
