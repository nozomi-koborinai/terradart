// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `google_organizations`.
const Set<String> _googleOrganizationsSensitive = <String>{};

/// Factory wrapper for `google_organizations`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleOrganizations extends Data {
  DataGoogleOrganizations(
    super.localName, {
    TfArg<String>? filter,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {'filter': ?filter});

  static const String tfType = 'google_organizations';

  @override
  Set<String> get sensitiveFields => _googleOrganizationsSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `organizations` attribute.
  TfRef<List<Map<String, Object?>>> get organizations =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'organizations');

  /// Reference to `filter` attribute.
  TfRef<String> get filter => TfRef.attribute<String>(this, 'filter');
}
