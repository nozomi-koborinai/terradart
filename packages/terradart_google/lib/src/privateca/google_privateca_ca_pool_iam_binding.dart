// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../iam/iam_principal.dart' show IamPrincipal;
import '../privateca/google_privateca_ca_pool.dart' show GooglePrivatecaCaPool;

/// Sensitive field paths for `google_privateca_ca_pool_iam_binding`.
const Set<String> _googlePrivatecaCaPoolIamBindingSensitive = <String>{};

/// Typed helper for the `condition` block of
/// `google_privateca_ca_pool_iam_binding` (derived from provider schema).
@immutable
final class PrivatecaCaPoolIamBindingCondition {
  const PrivatecaCaPoolIamBindingCondition({
    this.description,
    required this.expression,
    required this.title,
  });

  final TfArg<String>? description;

  final TfArg<String> expression;

  final TfArg<String> title;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'expression': expression.toTfJson(),
    'title': title.toTfJson(),
  };
}

/// Factory wrapper for `google_privateca_ca_pool_iam_binding`.
///
/// Authoritative IAM binding for a single `role` on a Private CA pool.
///
/// Replaces the entire member list for that role. Prefer
/// [GooglePrivatecaCaPoolIamMember] for additive grants.
final class GooglePrivatecaCaPoolIamBinding extends Resource {
  GooglePrivatecaCaPoolIamBinding(
    super.localName, {
    required RefTo<GooglePrivatecaCaPool> caPool,
    required TfArg<String> role,
    required List<IamPrincipal> members,
    PrivatecaCaPoolIamBindingCondition? condition,
    TfArg<String>? location,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'ca_pool': caPool.encodeAs('id'),
           'role': role,
           'members': members.encode(),
           if (condition != null)
             'condition': TfArg.literal(condition.encode()),
           'location': ?location,
           'project': ?project,
         },
       );

  static const String tfType = 'google_privateca_ca_pool_iam_binding';

  @override
  Set<String> get sensitiveFields => _googlePrivatecaCaPoolIamBindingSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GooglePrivatecaCaPoolIamBinding>`.
  RefTo<GooglePrivatecaCaPoolIamBinding> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `ca_pool` attribute.
  TfRef<String> get caPool => TfRef.attribute<String>(this, 'ca_pool');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `members` attribute.
  TfRef<List<String>> get members =>
      TfRef.attribute<List<String>>(this, 'members');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `role` attribute.
  TfRef<String> get role => TfRef.attribute<String>(this, 'role');
}
