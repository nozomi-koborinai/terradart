// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../resiliencehubv2/aws_resiliencehubv2_service.dart'
    show AwsResiliencehubv2Service;

/// Sensitive field paths for `aws_resiliencehubv2_assertion`.
const Set<String> _awsResiliencehubv2AssertionSensitive = <String>{};

/// Factory wrapper for `aws_resiliencehubv2_assertion`.
final class AwsResiliencehubv2Assertion extends Resource {
  AwsResiliencehubv2Assertion(
    super.localName, {
    TfArg<String>? region,
    required RefTo<AwsResiliencehubv2Service> serviceArn,
    required TfArg<String> text,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'service_arn': serviceArn.encodeAs('arn'),
           'text': text,
         },
       );

  static const String tfType = 'aws_resiliencehubv2_assertion';

  @override
  Set<String> get sensitiveFields => _awsResiliencehubv2AssertionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsResiliencehubv2Assertion>`.
  RefTo<AwsResiliencehubv2Assertion> get ref => RefTo.of(this);

  /// Reference to `assertion_id` attribute.
  TfRef<String> get assertionId =>
      TfRef.attribute<String>(this, 'assertion_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `service_arn` attribute.
  TfRef<String> get serviceArn => TfRef.attribute<String>(this, 'service_arn');

  /// Reference to `text` attribute.
  TfRef<String> get text => TfRef.attribute<String>(this, 'text');
}
