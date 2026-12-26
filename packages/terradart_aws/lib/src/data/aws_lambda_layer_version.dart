// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../lambda/aws_lambda_layer_version.dart';

/// Sensitive field paths for `aws_lambda_layer_version`.
const Set<String> _awsLambdaLayerVersionSensitive = <String>{};

/// Data Lambda Layer Version Compatible enum for `compatible_architecture`.
extension type const DataLambdaLayerVersionCompatibleArchitecture._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataLambdaLayerVersionCompatibleArchitecture.variable(String name)
    : this._(TfArg.variable(name));
  DataLambdaLayerVersionCompatibleArchitecture.expression(String template)
    : this._(TfArg.expression(template));
  const DataLambdaLayerVersionCompatibleArchitecture.arg(TfArg<String> arg)
    : this._(arg);

  static const x8664 = DataLambdaLayerVersionCompatibleArchitecture._(
    TfArgLiteral('x86_64'),
  );
  static const arm64 = DataLambdaLayerVersionCompatibleArchitecture._(
    TfArgLiteral('arm64'),
  );

  static const List<DataLambdaLayerVersionCompatibleArchitecture> values = [
    x8664,
    arm64,
  ];
}

/// Data Lambda Layer Version Compatible enum for `compatible_runtime`.
extension type const DataLambdaLayerVersionCompatibleRuntime._(TfArg<String> _)
    implements TfArg<String> {
  DataLambdaLayerVersionCompatibleRuntime.variable(String name)
    : this._(TfArg.variable(name));
  DataLambdaLayerVersionCompatibleRuntime.expression(String template)
    : this._(TfArg.expression(template));
  const DataLambdaLayerVersionCompatibleRuntime.arg(TfArg<String> arg)
    : this._(arg);

  static const nodejs = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('nodejs'),
  );
  static const nodejs4p3 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('nodejs4.3'),
  );
  static const nodejs6p10 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('nodejs6.10'),
  );
  static const nodejs8p10 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('nodejs8.10'),
  );
  static const nodejs10X = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('nodejs10.x'),
  );
  static const nodejs12X = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('nodejs12.x'),
  );
  static const nodejs14X = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('nodejs14.x'),
  );
  static const nodejs16X = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('nodejs16.x'),
  );
  static const nodejs18X = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('nodejs18.x'),
  );
  static const nodejs20X = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('nodejs20.x'),
  );
  static const nodejs22X = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('nodejs22.x'),
  );
  static const nodejs24X = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('nodejs24.x'),
  );
  static const java8 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('java8'),
  );
  static const java8Al2 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('java8.al2'),
  );
  static const java11 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('java11'),
  );
  static const java17 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('java17'),
  );
  static const java21 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('java21'),
  );
  static const java25 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('java25'),
  );
  static const python2p7 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('python2.7'),
  );
  static const python3p6 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('python3.6'),
  );
  static const python3p7 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('python3.7'),
  );
  static const python3p8 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('python3.8'),
  );
  static const python3p9 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('python3.9'),
  );
  static const python3p10 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('python3.10'),
  );
  static const python3p11 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('python3.11'),
  );
  static const python3p12 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('python3.12'),
  );
  static const python3p13 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('python3.13'),
  );
  static const python3p14 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('python3.14'),
  );
  static const dotnetcore1p0 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('dotnetcore1.0'),
  );
  static const dotnetcore2p0 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('dotnetcore2.0'),
  );
  static const dotnetcore2p1 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('dotnetcore2.1'),
  );
  static const dotnetcore3p1 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('dotnetcore3.1'),
  );
  static const dotnet6 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('dotnet6'),
  );
  static const dotnet8 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('dotnet8'),
  );
  static const dotnet10 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('dotnet10'),
  );
  static const nodejs4p3Edge = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('nodejs4.3-edge'),
  );
  static const go1X = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('go1.x'),
  );
  static const ruby2p5 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('ruby2.5'),
  );
  static const ruby2p7 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('ruby2.7'),
  );
  static const ruby3p2 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('ruby3.2'),
  );
  static const ruby3p3 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('ruby3.3'),
  );
  static const ruby3p4 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('ruby3.4'),
  );
  static const ruby4p0 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('ruby4.0'),
  );
  static const provided = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('provided'),
  );
  static const providedAl2 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('provided.al2'),
  );
  static const providedAl2023 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('provided.al2023'),
  );
  static const nodejs26X = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('nodejs26.x'),
  );
  static const python3p15 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('python3.15'),
  );
  static const java8Al2023 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('java8.al2023'),
  );
  static const java11Al2023 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('java11.al2023'),
  );
  static const java17Al2023 = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('java17.al2023'),
  );
  static const custom = DataLambdaLayerVersionCompatibleRuntime._(
    TfArgLiteral('custom'),
  );

  static const List<DataLambdaLayerVersionCompatibleRuntime> values = [
    nodejs,
    nodejs4p3,
    nodejs6p10,
    nodejs8p10,
    nodejs10X,
    nodejs12X,
    nodejs14X,
    nodejs16X,
    nodejs18X,
    nodejs20X,
    nodejs22X,
    nodejs24X,
    java8,
    java8Al2,
    java11,
    java17,
    java21,
    java25,
    python2p7,
    python3p6,
    python3p7,
    python3p8,
    python3p9,
    python3p10,
    python3p11,
    python3p12,
    python3p13,
    python3p14,
    dotnetcore1p0,
    dotnetcore2p0,
    dotnetcore2p1,
    dotnetcore3p1,
    dotnet6,
    dotnet8,
    dotnet10,
    nodejs4p3Edge,
    go1X,
    ruby2p5,
    ruby2p7,
    ruby3p2,
    ruby3p3,
    ruby3p4,
    ruby4p0,
    provided,
    providedAl2,
    providedAl2023,
    nodejs26X,
    python3p15,
    java8Al2023,
    java11Al2023,
    java17Al2023,
    custom,
  ];
}

/// Factory wrapper for `aws_lambda_layer_version`.
final class DataAwsLambdaLayerVersion extends Data {
  DataAwsLambdaLayerVersion(
    super.localName, {
    DataLambdaLayerVersionCompatibleArchitecture? compatibleArchitecture,
    DataLambdaLayerVersionCompatibleRuntime? compatibleRuntime,
    TfArg<String>? layerName,
    TfArg<String>? layerVersionArn,
    TfArg<String>? region,
    TfArg<num>? version,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'compatible_architecture': ?compatibleArchitecture,
           'compatible_runtime': ?compatibleRuntime,
           'layer_name': ?layerName,
           'layer_version_arn': ?layerVersionArn,
           'region': ?region,
           'version': ?version,
         },
       );

  static const String tfType = 'aws_lambda_layer_version';

  @override
  Set<String> get sensitiveFields => _awsLambdaLayerVersionSensitive;

  /// A reference to the `aws_lambda_layer_version` this data source reads, for
  /// arguments typed `RefTo<AwsLambdaLayerVersion>`.
  RefTo<AwsLambdaLayerVersion> get ref => refAs<AwsLambdaLayerVersion>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `code_sha256` attribute.
  TfRef<String> get codeSha256 => TfRef.attribute<String>(this, 'code_sha256');

  /// Reference to `compatible_architectures` attribute.
  TfRef<List<String>> get compatibleArchitectures =>
      TfRef.attribute<List<String>>(this, 'compatible_architectures');

  /// Reference to `compatible_runtimes` attribute.
  TfRef<List<String>> get compatibleRuntimes =>
      TfRef.attribute<List<String>>(this, 'compatible_runtimes');

  /// Reference to `created_date` attribute.
  TfRef<String> get createdDate =>
      TfRef.attribute<String>(this, 'created_date');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `layer_arn` attribute.
  TfRef<String> get layerArn => TfRef.attribute<String>(this, 'layer_arn');

  /// Reference to `license_info` attribute.
  TfRef<String> get licenseInfo =>
      TfRef.attribute<String>(this, 'license_info');

  /// Reference to `signing_job_arn` attribute.
  TfRef<String> get signingJobArn =>
      TfRef.attribute<String>(this, 'signing_job_arn');

  /// Reference to `signing_profile_version_arn` attribute.
  TfRef<String> get signingProfileVersionArn =>
      TfRef.attribute<String>(this, 'signing_profile_version_arn');

  /// Reference to `source_code_hash` attribute.
  TfRef<String> get sourceCodeHash =>
      TfRef.attribute<String>(this, 'source_code_hash');

  /// Reference to `source_code_size` attribute.
  TfRef<num> get sourceCodeSize =>
      TfRef.attribute<num>(this, 'source_code_size');

  /// Reference to `compatible_architecture` attribute.
  TfRef<String> get compatibleArchitecture =>
      TfRef.attribute<String>(this, 'compatible_architecture');

  /// Reference to `compatible_runtime` attribute.
  TfRef<String> get compatibleRuntime =>
      TfRef.attribute<String>(this, 'compatible_runtime');

  /// Reference to `layer_name` attribute.
  TfRef<String> get layerName => TfRef.attribute<String>(this, 'layer_name');

  /// Reference to `layer_version_arn` attribute.
  TfRef<String> get layerVersionArn =>
      TfRef.attribute<String>(this, 'layer_version_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `version` attribute.
  TfRef<num> get version => TfRef.attribute<num>(this, 'version');
}
