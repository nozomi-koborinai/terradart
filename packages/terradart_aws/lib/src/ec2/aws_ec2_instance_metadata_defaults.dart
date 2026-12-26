// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_ec2_instance_metadata_defaults`.
const Set<String> _awsEc2InstanceMetadataDefaultsSensitive = <String>{};

/// Ec2 Instance Metadata Defaults Http enum for `http_endpoint`.
extension type const Ec2InstanceMetadataDefaultsHttpEndpoint._(TfArg<String> _)
    implements TfArg<String> {
  Ec2InstanceMetadataDefaultsHttpEndpoint.variable(String name)
    : this._(TfArg.variable(name));
  Ec2InstanceMetadataDefaultsHttpEndpoint.expression(String template)
    : this._(TfArg.expression(template));
  const Ec2InstanceMetadataDefaultsHttpEndpoint.arg(TfArg<String> arg)
    : this._(arg);

  static const disabled = Ec2InstanceMetadataDefaultsHttpEndpoint._(
    TfArgLiteral('disabled'),
  );
  static const enabled = Ec2InstanceMetadataDefaultsHttpEndpoint._(
    TfArgLiteral('enabled'),
  );
  static const noPreference = Ec2InstanceMetadataDefaultsHttpEndpoint._(
    TfArgLiteral('no-preference'),
  );

  static const List<Ec2InstanceMetadataDefaultsHttpEndpoint> values = [
    disabled,
    enabled,
    noPreference,
  ];
}

/// Ec2 Instance Metadata Defaults Http enum for `http_tokens`.
extension type const Ec2InstanceMetadataDefaultsHttpTokens._(TfArg<String> _)
    implements TfArg<String> {
  Ec2InstanceMetadataDefaultsHttpTokens.variable(String name)
    : this._(TfArg.variable(name));
  Ec2InstanceMetadataDefaultsHttpTokens.expression(String template)
    : this._(TfArg.expression(template));
  const Ec2InstanceMetadataDefaultsHttpTokens.arg(TfArg<String> arg)
    : this._(arg);

  static const optional = Ec2InstanceMetadataDefaultsHttpTokens._(
    TfArgLiteral('optional'),
  );
  static const required = Ec2InstanceMetadataDefaultsHttpTokens._(
    TfArgLiteral('required'),
  );
  static const noPreference = Ec2InstanceMetadataDefaultsHttpTokens._(
    TfArgLiteral('no-preference'),
  );

  static const List<Ec2InstanceMetadataDefaultsHttpTokens> values = [
    optional,
    required,
    noPreference,
  ];
}

/// Ec2 Instance Metadata Defaults Instance Metadata enum for `instance_metadata_tags`.
extension type const Ec2InstanceMetadataDefaultsInstanceMetadataTags._(
  TfArg<String> _
)
    implements TfArg<String> {
  Ec2InstanceMetadataDefaultsInstanceMetadataTags.variable(String name)
    : this._(TfArg.variable(name));
  Ec2InstanceMetadataDefaultsInstanceMetadataTags.expression(String template)
    : this._(TfArg.expression(template));
  const Ec2InstanceMetadataDefaultsInstanceMetadataTags.arg(TfArg<String> arg)
    : this._(arg);

  static const disabled = Ec2InstanceMetadataDefaultsInstanceMetadataTags._(
    TfArgLiteral('disabled'),
  );
  static const enabled = Ec2InstanceMetadataDefaultsInstanceMetadataTags._(
    TfArgLiteral('enabled'),
  );
  static const noPreference = Ec2InstanceMetadataDefaultsInstanceMetadataTags._(
    TfArgLiteral('no-preference'),
  );

  static const List<Ec2InstanceMetadataDefaultsInstanceMetadataTags> values = [
    disabled,
    enabled,
    noPreference,
  ];
}

/// Factory wrapper for `aws_ec2_instance_metadata_defaults`.
final class AwsEc2InstanceMetadataDefaults extends Resource {
  AwsEc2InstanceMetadataDefaults(
    super.localName, {
    Ec2InstanceMetadataDefaultsHttpEndpoint? httpEndpoint,
    TfArg<num>? httpPutResponseHopLimit,
    Ec2InstanceMetadataDefaultsHttpTokens? httpTokens,
    Ec2InstanceMetadataDefaultsInstanceMetadataTags? instanceMetadataTags,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'http_endpoint': ?httpEndpoint,
           'http_put_response_hop_limit': ?httpPutResponseHopLimit,
           'http_tokens': ?httpTokens,
           'instance_metadata_tags': ?instanceMetadataTags,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_ec2_instance_metadata_defaults';

  @override
  Set<String> get sensitiveFields => _awsEc2InstanceMetadataDefaultsSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsEc2InstanceMetadataDefaults>`.
  RefTo<AwsEc2InstanceMetadataDefaults> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `http_endpoint` attribute.
  TfRef<String> get httpEndpoint =>
      TfRef.attribute<String>(this, 'http_endpoint');

  /// Reference to `http_put_response_hop_limit` attribute.
  TfRef<num> get httpPutResponseHopLimit =>
      TfRef.attribute<num>(this, 'http_put_response_hop_limit');

  /// Reference to `http_tokens` attribute.
  TfRef<String> get httpTokens => TfRef.attribute<String>(this, 'http_tokens');

  /// Reference to `instance_metadata_tags` attribute.
  TfRef<String> get instanceMetadataTags =>
      TfRef.attribute<String>(this, 'instance_metadata_tags');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
