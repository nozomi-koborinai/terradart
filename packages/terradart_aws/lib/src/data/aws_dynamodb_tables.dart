// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_dynamodb_tables`.
const Set<String> _awsDynamodbTablesSensitive = <String>{};

/// Factory wrapper for `aws_dynamodb_tables`.
final class DataAwsDynamodbTables extends Data {
  DataAwsDynamodbTables(
    super.localName, {
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {'region': ?region});

  static const String tfType = 'aws_dynamodb_tables';

  @override
  Set<String> get sensitiveFields => _awsDynamodbTablesSensitive;

  /// Reference to `names` attribute.
  TfRef<List<String>> get names => TfRef.attribute<List<String>>(this, 'names');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
