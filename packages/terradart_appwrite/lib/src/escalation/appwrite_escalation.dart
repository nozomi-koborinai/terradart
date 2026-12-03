// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `appwrite_escalation`.
const Set<String> _appwriteEscalationSensitive = <String>{};

/// Typed helper for the `steps` block of
/// `appwrite_escalation` (derived from provider schema).
@immutable
final class EscalationSteps {
  const EscalationSteps({this.delay, this.roles, this.userIds});

  final TfArg<num>? delay;

  final TfArg<List<String>>? roles;

  final TfArg<List<String>>? userIds;

  @internal
  Map<String, Object?> encode() => {
    'delay': ?delay?.toTfJson(),
    'roles': ?roles?.toTfJson(),
    'user_ids': ?userIds?.toTfJson(),
  };
}

/// Factory wrapper for `appwrite_escalation`.
///
/// Manages an escalation of an Appwrite organization: who a monitor's firing
/// alert notifies, step by step, until a member acknowledges it.
final class AppwriteEscalation extends Resource {
  static const String tfType = 'appwrite_escalation';

  AppwriteEscalation(
    super.localName, {
    required TfArg<String> name,
    TfArg<String>? organizationId,
    TfArg<num>? repeat,
    required List<EscalationSteps> steps,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'organization_id': ?organizationId,
           'repeat': ?repeat,
           'steps': TfArg.literal([for (final e in steps) e.encode()]),
         },
       );

  @override
  Set<String> get sensitiveFields => _appwriteEscalationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AppwriteEscalation>`.
  RefTo<AppwriteEscalation> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `organization_id` attribute.
  TfRef<String> get organizationId =>
      TfRef.attribute<String>(this, 'organization_id');

  /// Reference to `repeat` attribute.
  TfRef<num> get repeat => TfRef.attribute<num>(this, 'repeat');
}
