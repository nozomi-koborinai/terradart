// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_instance.dart' show GoogleComputeInstance;

/// Sensitive field paths for `google_compute_instance_serial_port`.
const Set<String> _googleComputeInstanceSerialPortSensitive = <String>{};

/// Factory wrapper for `google_compute_instance_serial_port`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleComputeInstanceSerialPort extends Data {
  DataGoogleComputeInstanceSerialPort(
    super.localName, {
    required RefTo<GoogleComputeInstance> instance,
    required TfArg<num> port,
    TfArg<String>? project,
    TfArg<String>? zone,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'instance': instance.encodeAs('name'),
           'port': port,
           'project': ?project,
           'zone': ?zone,
         },
       );

  static const String tfType = 'google_compute_instance_serial_port';

  @override
  Set<String> get sensitiveFields => _googleComputeInstanceSerialPortSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `contents` attribute.
  TfRef<String> get contents => TfRef.attribute<String>(this, 'contents');

  /// Reference to `instance` attribute.
  TfRef<String> get instance => TfRef.attribute<String>(this, 'instance');

  /// Reference to `port` attribute.
  TfRef<num> get port => TfRef.attribute<num>(this, 'port');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `zone` attribute.
  TfRef<String> get zone => TfRef.attribute<String>(this, 'zone');
}
