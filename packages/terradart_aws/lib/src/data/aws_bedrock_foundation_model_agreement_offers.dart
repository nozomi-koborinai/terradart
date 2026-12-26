// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_bedrock_foundation_model_agreement_offers`.
const Set<String> _awsBedrockFoundationModelAgreementOffersSensitive =
    <String>{};

/// Data Bedrock Foundation Model Agreement Offers Offer enum for `offer_type`.
extension type const DataBedrockFoundationModelAgreementOffersOfferType._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataBedrockFoundationModelAgreementOffersOfferType.variable(String name)
    : this._(TfArg.variable(name));
  DataBedrockFoundationModelAgreementOffersOfferType.expression(String template)
    : this._(TfArg.expression(template));
  const DataBedrockFoundationModelAgreementOffersOfferType.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const all = DataBedrockFoundationModelAgreementOffersOfferType._(
    TfArgLiteral('ALL'),
  );
  static const public = DataBedrockFoundationModelAgreementOffersOfferType._(
    TfArgLiteral('PUBLIC'),
  );

  static const List<DataBedrockFoundationModelAgreementOffersOfferType> values =
      [all, public];
}

/// Factory wrapper for `aws_bedrock_foundation_model_agreement_offers`.
final class DataAwsBedrockFoundationModelAgreementOffers extends Data {
  DataAwsBedrockFoundationModelAgreementOffers(
    super.localName, {
    required TfArg<String> modelId,
    DataBedrockFoundationModelAgreementOffersOfferType? offerType,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'model_id': modelId,
           'offer_type': ?offerType,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_bedrock_foundation_model_agreement_offers';

  @override
  Set<String> get sensitiveFields =>
      _awsBedrockFoundationModelAgreementOffersSensitive;

  /// Reference to `offers` attribute.
  TfRef<List<Map<String, Object?>>> get offers =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'offers');

  /// Reference to `model_id` attribute.
  TfRef<String> get modelId => TfRef.attribute<String>(this, 'model_id');

  /// Reference to `offer_type` attribute.
  TfRef<String> get offerType => TfRef.attribute<String>(this, 'offer_type');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
