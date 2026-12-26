// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_polly_voices`.
const Set<String> _awsPollyVoicesSensitive = <String>{};

/// Data Polly Voices enum for `engine`.
extension type const DataPollyVoicesEngine._(TfArg<String> _)
    implements TfArg<String> {
  DataPollyVoicesEngine.variable(String name) : this._(TfArg.variable(name));
  DataPollyVoicesEngine.expression(String template)
    : this._(TfArg.expression(template));
  const DataPollyVoicesEngine.arg(TfArg<String> arg) : this._(arg);

  static const standard = DataPollyVoicesEngine._(TfArgLiteral('standard'));
  static const neural = DataPollyVoicesEngine._(TfArgLiteral('neural'));
  static const longForm = DataPollyVoicesEngine._(TfArgLiteral('long-form'));
  static const generative = DataPollyVoicesEngine._(TfArgLiteral('generative'));

  static const List<DataPollyVoicesEngine> values = [
    standard,
    neural,
    longForm,
    generative,
  ];
}

/// Data Polly Voices Language enum for `language_code`.
extension type const DataPollyVoicesLanguageCode._(TfArg<String> _)
    implements TfArg<String> {
  DataPollyVoicesLanguageCode.variable(String name)
    : this._(TfArg.variable(name));
  DataPollyVoicesLanguageCode.expression(String template)
    : this._(TfArg.expression(template));
  const DataPollyVoicesLanguageCode.arg(TfArg<String> arg) : this._(arg);

  static const arb = DataPollyVoicesLanguageCode._(TfArgLiteral('arb'));
  static const cmnCn = DataPollyVoicesLanguageCode._(TfArgLiteral('cmn-CN'));
  static const cyGb = DataPollyVoicesLanguageCode._(TfArgLiteral('cy-GB'));
  static const daDk = DataPollyVoicesLanguageCode._(TfArgLiteral('da-DK'));
  static const deDe = DataPollyVoicesLanguageCode._(TfArgLiteral('de-DE'));
  static const enAu = DataPollyVoicesLanguageCode._(TfArgLiteral('en-AU'));
  static const enGb = DataPollyVoicesLanguageCode._(TfArgLiteral('en-GB'));
  static const enGbWls = DataPollyVoicesLanguageCode._(
    TfArgLiteral('en-GB-WLS'),
  );
  static const enIn = DataPollyVoicesLanguageCode._(TfArgLiteral('en-IN'));
  static const enUs = DataPollyVoicesLanguageCode._(TfArgLiteral('en-US'));
  static const esEs = DataPollyVoicesLanguageCode._(TfArgLiteral('es-ES'));
  static const esMx = DataPollyVoicesLanguageCode._(TfArgLiteral('es-MX'));
  static const esUs = DataPollyVoicesLanguageCode._(TfArgLiteral('es-US'));
  static const frCa = DataPollyVoicesLanguageCode._(TfArgLiteral('fr-CA'));
  static const frFr = DataPollyVoicesLanguageCode._(TfArgLiteral('fr-FR'));
  static const isIs = DataPollyVoicesLanguageCode._(TfArgLiteral('is-IS'));
  static const itIt = DataPollyVoicesLanguageCode._(TfArgLiteral('it-IT'));
  static const jaJp = DataPollyVoicesLanguageCode._(TfArgLiteral('ja-JP'));
  static const hiIn = DataPollyVoicesLanguageCode._(TfArgLiteral('hi-IN'));
  static const koKr = DataPollyVoicesLanguageCode._(TfArgLiteral('ko-KR'));
  static const nbNo = DataPollyVoicesLanguageCode._(TfArgLiteral('nb-NO'));
  static const nlNl = DataPollyVoicesLanguageCode._(TfArgLiteral('nl-NL'));
  static const plPl = DataPollyVoicesLanguageCode._(TfArgLiteral('pl-PL'));
  static const ptBr = DataPollyVoicesLanguageCode._(TfArgLiteral('pt-BR'));
  static const ptPt = DataPollyVoicesLanguageCode._(TfArgLiteral('pt-PT'));
  static const roRo = DataPollyVoicesLanguageCode._(TfArgLiteral('ro-RO'));
  static const ruRu = DataPollyVoicesLanguageCode._(TfArgLiteral('ru-RU'));
  static const svSe = DataPollyVoicesLanguageCode._(TfArgLiteral('sv-SE'));
  static const trTr = DataPollyVoicesLanguageCode._(TfArgLiteral('tr-TR'));
  static const enNz = DataPollyVoicesLanguageCode._(TfArgLiteral('en-NZ'));
  static const enZa = DataPollyVoicesLanguageCode._(TfArgLiteral('en-ZA'));
  static const caEs = DataPollyVoicesLanguageCode._(TfArgLiteral('ca-ES'));
  static const deAt = DataPollyVoicesLanguageCode._(TfArgLiteral('de-AT'));
  static const yueCn = DataPollyVoicesLanguageCode._(TfArgLiteral('yue-CN'));
  static const arAe = DataPollyVoicesLanguageCode._(TfArgLiteral('ar-AE'));
  static const fiFi = DataPollyVoicesLanguageCode._(TfArgLiteral('fi-FI'));
  static const enIe = DataPollyVoicesLanguageCode._(TfArgLiteral('en-IE'));
  static const nlBe = DataPollyVoicesLanguageCode._(TfArgLiteral('nl-BE'));
  static const frBe = DataPollyVoicesLanguageCode._(TfArgLiteral('fr-BE'));
  static const csCz = DataPollyVoicesLanguageCode._(TfArgLiteral('cs-CZ'));
  static const deCh = DataPollyVoicesLanguageCode._(TfArgLiteral('de-CH'));
  static const enSg = DataPollyVoicesLanguageCode._(TfArgLiteral('en-SG'));

  static const List<DataPollyVoicesLanguageCode> values = [
    arb,
    cmnCn,
    cyGb,
    daDk,
    deDe,
    enAu,
    enGb,
    enGbWls,
    enIn,
    enUs,
    esEs,
    esMx,
    esUs,
    frCa,
    frFr,
    isIs,
    itIt,
    jaJp,
    hiIn,
    koKr,
    nbNo,
    nlNl,
    plPl,
    ptBr,
    ptPt,
    roRo,
    ruRu,
    svSe,
    trTr,
    enNz,
    enZa,
    caEs,
    deAt,
    yueCn,
    arAe,
    fiFi,
    enIe,
    nlBe,
    frBe,
    csCz,
    deCh,
    enSg,
  ];
}

/// Typed helper for the `voices` block of
/// `aws_polly_voices` (derived from provider schema).
@immutable
final class DataPollyVoices {
  const DataPollyVoices();

  @internal
  Map<String, Object?> encode() => {};
}

/// Factory wrapper for `aws_polly_voices`.
final class DataAwsPollyVoices extends Data {
  DataAwsPollyVoices(
    super.localName, {
    DataPollyVoicesEngine? engine,
    TfArg<bool>? includeAdditionalLanguageCodes,
    DataPollyVoicesLanguageCode? languageCode,
    TfArg<String>? region,
    List<DataPollyVoices>? voices,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'engine': ?engine,
           'include_additional_language_codes': ?includeAdditionalLanguageCodes,
           'language_code': ?languageCode,
           'region': ?region,
           if (voices != null)
             'voices': TfArg.literal([for (final e in voices) e.encode()]),
         },
       );

  static const String tfType = 'aws_polly_voices';

  @override
  Set<String> get sensitiveFields => _awsPollyVoicesSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `engine` attribute.
  TfRef<String> get engine => TfRef.attribute<String>(this, 'engine');

  /// Reference to `include_additional_language_codes` attribute.
  TfRef<bool> get includeAdditionalLanguageCodes =>
      TfRef.attribute<bool>(this, 'include_additional_language_codes');

  /// Reference to `language_code` attribute.
  TfRef<String> get languageCode =>
      TfRef.attribute<String>(this, 'language_code');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
