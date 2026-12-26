// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../amplify/aws_amplify_app.dart' show AwsAmplifyApp;
import '../amplify/aws_amplify_branch.dart' show AwsAmplifyBranch;

/// Sensitive field paths for `aws_amplify_webhook`.
const Set<String> _awsAmplifyWebhookSensitive = <String>{};

/// Factory wrapper for `aws_amplify_webhook`.
final class AwsAmplifyWebhook extends Resource {
  AwsAmplifyWebhook(
    super.localName, {
    required RefTo<AwsAmplifyApp> appId,
    required RefTo<AwsAmplifyBranch> branchName,
    TfArg<String>? description,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'app_id': appId.encodeAs('id'),
           'branch_name': branchName.encodeAs('branch_name'),
           'description': ?description,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_amplify_webhook';

  @override
  Set<String> get sensitiveFields => _awsAmplifyWebhookSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsAmplifyWebhook>`.
  RefTo<AwsAmplifyWebhook> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `url` attribute.
  TfRef<String> get url => TfRef.attribute<String>(this, 'url');

  /// Reference to `app_id` attribute.
  TfRef<String> get appId => TfRef.attribute<String>(this, 'app_id');

  /// Reference to `branch_name` attribute.
  TfRef<String> get branchName => TfRef.attribute<String>(this, 'branch_name');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
