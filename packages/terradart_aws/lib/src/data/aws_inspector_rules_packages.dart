// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_inspector_rules_packages`.
const Set<String> _awsInspectorRulesPackagesSensitive = <String>{};

/// Factory wrapper for `aws_inspector_rules_packages`.
final class DataAwsInspectorRulesPackages extends Data {
  DataAwsInspectorRulesPackages(
    super.localName, {
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {'region': ?region});

  static const String tfType = 'aws_inspector_rules_packages';

  @override
  Set<String> get sensitiveFields => _awsInspectorRulesPackagesSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arns` attribute.
  TfRef<List<String>> get arns => TfRef.attribute<List<String>>(this, 'arns');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
