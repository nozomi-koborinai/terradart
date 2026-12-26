// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_reservation.dart'
    show GoogleComputeReservation;

/// Sensitive field paths for `google_compute_reservation_block`.
const Set<String> _googleComputeReservationBlockSensitive = <String>{};

/// Factory wrapper for `google_compute_reservation_block`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleComputeReservationBlock extends Data {
  DataGoogleComputeReservationBlock(
    super.localName, {
    required TfArg<String> name,
    TfArg<String>? project,
    required RefTo<GoogleComputeReservation> reservation,
    TfArg<String>? zone,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'project': ?project,
           'reservation': reservation.encodeAs('name'),
           'zone': ?zone,
         },
       );

  static const String tfType = 'google_compute_reservation_block';

  @override
  Set<String> get sensitiveFields => _googleComputeReservationBlockSensitive;

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `kind` attribute.
  TfRef<String> get kindAttr => TfRef.attribute<String>(this, 'kind');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `block_count` attribute.
  TfRef<num> get blockCount => TfRef.attribute<num>(this, 'block_count');

  /// Reference to `creation_timestamp` attribute.
  TfRef<String> get creationTimestamp =>
      TfRef.attribute<String>(this, 'creation_timestamp');

  /// Reference to `health_info` attribute.
  TfRef<List<Map<String, Object?>>> get healthInfo =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'health_info');

  /// Reference to `in_use_count` attribute.
  TfRef<num> get inUseCount => TfRef.attribute<num>(this, 'in_use_count');

  /// Reference to `physical_topology` attribute.
  TfRef<List<Map<String, Object?>>> get physicalTopology =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'physical_topology');

  /// Reference to `reservation_maintenance` attribute.
  TfRef<List<Map<String, Object?>>> get reservationMaintenance =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'reservation_maintenance',
      );

  /// Reference to `reservation_sub_block_count` attribute.
  TfRef<num> get reservationSubBlockCount =>
      TfRef.attribute<num>(this, 'reservation_sub_block_count');

  /// Reference to `reservation_sub_block_in_use_count` attribute.
  TfRef<num> get reservationSubBlockInUseCount =>
      TfRef.attribute<num>(this, 'reservation_sub_block_in_use_count');

  /// Reference to `resource_id` attribute.
  TfRef<String> get resourceId => TfRef.attribute<String>(this, 'resource_id');

  /// Reference to `self_link` attribute.
  TfRef<String> get selfLink => TfRef.attribute<String>(this, 'self_link');

  /// Reference to `self_link_with_id` attribute.
  TfRef<String> get selfLinkWithId =>
      TfRef.attribute<String>(this, 'self_link_with_id');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `sub_block_names` attribute.
  TfRef<List<String>> get subBlockNames =>
      TfRef.attribute<List<String>>(this, 'sub_block_names');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `reservation` attribute.
  TfRef<String> get reservation => TfRef.attribute<String>(this, 'reservation');

  /// Reference to `zone` attribute.
  TfRef<String> get zone => TfRef.attribute<String>(this, 'zone');
}
