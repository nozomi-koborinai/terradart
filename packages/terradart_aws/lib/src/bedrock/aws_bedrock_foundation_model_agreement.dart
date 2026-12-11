// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_bedrock_foundation_model_agreement`.
const Set<String> _awsBedrockFoundationModelAgreementSensitive = <String>{};

/// Factory wrapper for `aws_bedrock_foundation_model_agreement`.
final class AwsBedrockFoundationModelAgreement extends Resource {
  AwsBedrockFoundationModelAgreement(
    super.localName, {
    required TfArg<String> modelId,
    required TfArg<String> offerToken,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'model_id': modelId,
           'offer_token': offerToken,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_bedrock_foundation_model_agreement';

  @override
  Set<String> get sensitiveFields =>
      _awsBedrockFoundationModelAgreementSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsBedrockFoundationModelAgreement>`.
  RefTo<AwsBedrockFoundationModelAgreement> get ref => RefTo.of(this);

  /// Reference to `model_id` attribute.
  TfRef<String> get modelId => TfRef.attribute<String>(this, 'model_id');

  /// Reference to `offer_token` attribute.
  TfRef<String> get offerToken => TfRef.attribute<String>(this, 'offer_token');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
