// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../vmwareengine/google_vmwareengine_private_cloud.dart'
    show GoogleVmwareenginePrivateCloud;

/// Sensitive field paths for `google_vmwareengine_nsx_credentials`.
const Set<String> _googleVmwareengineNsxCredentialsSensitive = <String>{};

/// Factory wrapper for `google_vmwareengine_nsx_credentials`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleVmwareengineNsxCredentials extends Data {
  DataGoogleVmwareengineNsxCredentials(
    super.localName, {
    required RefTo<GoogleVmwareenginePrivateCloud> parent,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {'parent': parent.encodeAs('id')});

  static const String tfType = 'google_vmwareengine_nsx_credentials';

  @override
  Set<String> get sensitiveFields => _googleVmwareengineNsxCredentialsSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `password` attribute.
  TfRef<String> get password => TfRef.attribute<String>(this, 'password');

  /// Reference to `username` attribute.
  TfRef<String> get username => TfRef.attribute<String>(this, 'username');

  /// Reference to `parent` attribute.
  TfRef<String> get parent => TfRef.attribute<String>(this, 'parent');
}
