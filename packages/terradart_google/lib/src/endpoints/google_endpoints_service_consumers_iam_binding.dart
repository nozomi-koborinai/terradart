// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../endpoints/google_endpoints_service.dart' show GoogleEndpointsService;
import '../iam/iam_principal.dart' show IamPrincipal;

/// Sensitive field paths for `google_endpoints_service_consumers_iam_binding`.
const Set<String> _googleEndpointsServiceConsumersIamBindingSensitive =
    <String>{};

/// Typed helper for the `condition` block of
/// `google_endpoints_service_consumers_iam_binding` (derived from provider schema).
@immutable
final class EndpointsServiceConsumersIamBindingCondition {
  const EndpointsServiceConsumersIamBindingCondition({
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

/// Factory wrapper for `google_endpoints_service_consumers_iam_binding`.
///
/// Authoritative IAM binding for a single `role` on a Cloud Endpoints service consumer.
///
/// Replaces the entire member list for that role, overwriting grants made
/// outside Terraform. Prefer [GoogleEndpointsServiceConsumersIamMember] for additive grants.
final class GoogleEndpointsServiceConsumersIamBinding extends Resource {
  GoogleEndpointsServiceConsumersIamBinding(
    super.localName, {
    required RefTo<GoogleEndpointsService> serviceName,
    required TfArg<String> consumerProject,
    required TfArg<String> role,
    required List<IamPrincipal> members,
    EndpointsServiceConsumersIamBindingCondition? condition,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'service_name': serviceName.encodeAs('service_name'),
           'consumer_project': consumerProject,
           'role': role,
           'members': members.encode(),
           if (condition != null)
             'condition': TfArg.literal(condition.encode()),
         },
       );

  static const String tfType = 'google_endpoints_service_consumers_iam_binding';

  @override
  Set<String> get sensitiveFields =>
      _googleEndpointsServiceConsumersIamBindingSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleEndpointsServiceConsumersIamBinding>`.
  RefTo<GoogleEndpointsServiceConsumersIamBinding> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `consumer_project` attribute.
  TfRef<String> get consumerProject =>
      TfRef.attribute<String>(this, 'consumer_project');

  /// Reference to `members` attribute.
  TfRef<List<String>> get members =>
      TfRef.attribute<List<String>>(this, 'members');

  /// Reference to `role` attribute.
  TfRef<String> get role => TfRef.attribute<String>(this, 'role');

  /// Reference to `service_name` attribute.
  TfRef<String> get serviceName =>
      TfRef.attribute<String>(this, 'service_name');
}
