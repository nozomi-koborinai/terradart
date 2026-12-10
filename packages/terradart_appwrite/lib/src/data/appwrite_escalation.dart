// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';
import '../escalation/appwrite_escalation.dart';

/// Sensitive field paths for `appwrite_escalation`.
const Set<String> _appwriteEscalationSensitive = <String>{};

/// Factory wrapper for `appwrite_escalation`.
///
/// Fetches an escalation of an Appwrite organization by ID: who a monitor's
/// firing alert notifies, step by step, until a member acknowledges it.
final class DataAppwriteEscalation extends Data {
  static const String tfType = 'appwrite_escalation';

  DataAppwriteEscalation(
    super.localName, {
    required TfArg<String> id,
    TfArg<String>? organizationId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'id': id, 'organization_id': ?organizationId},
       );

  @override
  Set<String> get sensitiveFields => _appwriteEscalationSensitive;

  /// A reference to the `appwrite_escalation` this data source reads, for
  /// arguments typed `RefTo<AppwriteEscalation>`.
  RefTo<AppwriteEscalation> get ref =>
      RefTo.read(this); // ignore: invalid_use_of_internal_member

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `repeat` attribute.
  TfRef<num> get repeat => TfRef.attribute<num>(this, 'repeat');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `organization_id` attribute.
  TfRef<String> get organizationId =>
      TfRef.attribute<String>(this, 'organization_id');
}
