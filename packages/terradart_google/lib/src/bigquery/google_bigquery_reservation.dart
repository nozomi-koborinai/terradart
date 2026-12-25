// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../bigquery/google_bigquery_reservation_group.dart'
    show GoogleBigqueryReservationGroup;

/// Sensitive field paths for `google_bigquery_reservation`.
const Set<String> _googleBigqueryReservationSensitive = <String>{};

// ===========================================================================
// Enums
// ===========================================================================

/// BigQuery reservation edition for
/// `google_bigquery_reservation.edition`. Determines feature set and
/// billing tier. Documented values (per the field description):
/// `STANDARD`, `ENTERPRISE`, `ENTERPRISE_PLUS`. The provider schema
/// does not enumerate values explicitly; new editions ship as the
/// BigQuery product evolves. Distinct from
/// `BigqueryCapacityCommitmentEdition` by design (the two resources
/// reference the same GCP enum but are kept separate at the Dart type
/// level to preserve resource-scoped naming).
extension type const BigqueryReservationEdition._(TfArg<String> _)
    implements TfArg<String> {
  BigqueryReservationEdition.variable(String name)
    : this._(TfArg.variable(name));
  BigqueryReservationEdition.expression(String template)
    : this._(TfArg.expression(template));
  const BigqueryReservationEdition.arg(TfArg<String> arg) : this._(arg);

  static const standard = BigqueryReservationEdition._(
    TfArgLiteral('STANDARD'),
  );
  static const enterprise = BigqueryReservationEdition._(
    TfArgLiteral('ENTERPRISE'),
  );
  static const enterprisePlus = BigqueryReservationEdition._(
    TfArgLiteral('ENTERPRISE_PLUS'),
  );

  static const List<BigqueryReservationEdition> values = [
    standard,
    enterprise,
    enterprisePlus,
  ];
}

// ===========================================================================
// Nested block helpers
// ===========================================================================

/// `autoscale` block — enables pay-as-you-go slot scaling on top of
/// the [slotCapacity] floor. [maxSlots] caps the dynamic upper bound;
/// the API reports the live `current_slots` value back through the
/// `autoscale.current_slots` computed attribute (not surfaced here —
/// read via the underlying state if needed).
@immutable
class BigqueryReservationAutoscale {
  const BigqueryReservationAutoscale({this.maxSlots});

  final TfArg<int>? maxSlots;

  @internal
  Map<String, Object?> encode() => {
    if (maxSlots != null) 'max_slots': maxSlots!.toTfJson(),
  };
}

// ===========================================================================
// Factory
// ===========================================================================

/// Typed helper for the `scheduling_policy` block of
/// `google_bigquery_reservation` (derived from provider schema).
@immutable
final class BigqueryReservationSchedulingPolicy {
  const BigqueryReservationSchedulingPolicy({this.concurrency, this.maxSlots});

  final TfArg<num>? concurrency;

  final TfArg<num>? maxSlots;

  @internal
  Map<String, Object?> encode() => {
    'concurrency': ?concurrency?.toTfJson(),
    'max_slots': ?maxSlots?.toTfJson(),
  };
}

/// Factory wrapper for `google_bigquery_reservation`.
///
/// A reservation is a mechanism used to guarantee BigQuery slots to users.
///
/// A BigQuery **reservation** carves out dedicated slot capacity (the
/// unit of BigQuery parallelism) within an admin project / location.
/// Reservations partition committed slot pools (see
/// `google_bigquery_capacity_commitment`) into named buckets that can
/// be associated with projects / folders / orgs via
/// `google_bigquery_reservation_assignment`. Choosing an [edition]
/// (`STANDARD`, `ENTERPRISE`, or `ENTERPRISE_PLUS`) determines the
/// feature set and billing tier; the inline [autoscale] block enables
/// pay-as-you-go slot scaling on top of the [slotCapacity] floor.
///
/// Required identity:
/// - [localName]: Terraform local name (the address segment after
///   `google_bigquery_reservation.`).
/// - `name`: reservation name. Alphanumeric + dashes only.
/// - `slotCapacity`: minimum slots dedicated to this reservation.
///   Queries may borrow idle slots from sibling reservations in the
///   same admin project when [ignoreIdleSlots] is false (default).
///
/// Example:
/// ```dart
/// final analyticsRes = GoogleBigqueryReservation(
///   'analytics',
///   name: TfArg.literal('analytics-pool'),
///   location: TfArg.literal('US'),
///   slotCapacity: TfArg.literal(500),
///   ignoreIdleSlots: TfArg.literal(false),
///   edition: BigqueryReservationEdition.enterprise,
///   autoscale: const BigqueryReservationAutoscale(
///     maxSlots: TfArgLiteral(1000),
///   ),
/// );
/// ```
final class GoogleBigqueryReservation extends Resource {
  GoogleBigqueryReservation(
    super.localName, {
    required TfArg<String> name,
    TfArg<String>? location,
    required TfArg<num> slotCapacity,
    TfArg<bool>? ignoreIdleSlots,
    TfArg<num>? concurrency,
    BigqueryReservationEdition? edition,
    TfArg<String>? secondaryLocation,
    RefTo<GoogleBigqueryReservationGroup>? reservationGroup,
    BigqueryReservationAutoscale? autoscale,
    BigqueryReservationSchedulingPolicy? schedulingPolicy,
    TfArg<Map<String, String>>? labels,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'location': ?location,
           'slot_capacity': slotCapacity,
           'ignore_idle_slots': ?ignoreIdleSlots,
           'concurrency': ?concurrency,
           'edition': ?edition,
           'secondary_location': ?secondaryLocation,
           'reservation_group': ?reservationGroup?.encodeAs('name'),
           if (autoscale != null)
             'autoscale': TfArg.literal([autoscale.encode()]),
           if (schedulingPolicy != null)
             'scheduling_policy': TfArg.literal(schedulingPolicy.encode()),
           'labels': ?labels,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_bigquery_reservation';

  @override
  Set<String> get sensitiveFields => _googleBigqueryReservationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleBigqueryReservation>`.
  RefTo<GoogleBigqueryReservation> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `original_primary_location` attribute.
  TfRef<String> get originalPrimaryLocation =>
      TfRef.attribute<String>(this, 'original_primary_location');

  /// Reference to `primary_location` attribute.
  TfRef<String> get primaryLocation =>
      TfRef.attribute<String>(this, 'primary_location');

  /// Reference to `replication_status` attribute.
  TfRef<List<Map<String, Object?>>> get replicationStatus =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'replication_status');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `concurrency` attribute.
  TfRef<num> get concurrency => TfRef.attribute<num>(this, 'concurrency');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `edition` attribute.
  TfRef<String> get edition => TfRef.attribute<String>(this, 'edition');

  /// Reference to `ignore_idle_slots` attribute.
  TfRef<bool> get ignoreIdleSlots =>
      TfRef.attribute<bool>(this, 'ignore_idle_slots');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `reservation_group` attribute.
  TfRef<String> get reservationGroup =>
      TfRef.attribute<String>(this, 'reservation_group');

  /// Reference to `secondary_location` attribute.
  TfRef<String> get secondaryLocation =>
      TfRef.attribute<String>(this, 'secondary_location');

  /// Reference to `slot_capacity` attribute.
  TfRef<num> get slotCapacity => TfRef.attribute<num>(this, 'slot_capacity');
}
