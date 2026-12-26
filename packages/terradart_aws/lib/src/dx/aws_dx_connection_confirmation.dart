// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../dx/aws_dx_hosted_connection.dart' show AwsDxHostedConnection;

/// Sensitive field paths for `aws_dx_connection_confirmation`.
const Set<String> _awsDxConnectionConfirmationSensitive = <String>{};

/// Factory wrapper for `aws_dx_connection_confirmation`.
final class AwsDxConnectionConfirmation extends Resource {
  AwsDxConnectionConfirmation(
    super.localName, {
    required RefTo<AwsDxHostedConnection> connectionId,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'connection_id': connectionId.encodeAs('id'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_dx_connection_confirmation';

  @override
  Set<String> get sensitiveFields => _awsDxConnectionConfirmationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDxConnectionConfirmation>`.
  RefTo<AwsDxConnectionConfirmation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `connection_id` attribute.
  TfRef<String> get connectionId =>
      TfRef.attribute<String>(this, 'connection_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
