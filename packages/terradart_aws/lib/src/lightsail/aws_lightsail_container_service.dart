// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../lightsail/aws_lightsail_certificate.dart'
    show AwsLightsailCertificate;

/// Sensitive field paths for `aws_lightsail_container_service`.
const Set<String> _awsLightsailContainerServiceSensitive = <String>{};

/// Lightsail Container Service enum for `power`.
extension type const LightsailContainerServicePower._(TfArg<String> _)
    implements TfArg<String> {
  LightsailContainerServicePower.variable(String name)
    : this._(TfArg.variable(name));
  LightsailContainerServicePower.expression(String template)
    : this._(TfArg.expression(template));
  const LightsailContainerServicePower.arg(TfArg<String> arg) : this._(arg);

  static const nano = LightsailContainerServicePower._(TfArgLiteral('nano'));
  static const micro = LightsailContainerServicePower._(TfArgLiteral('micro'));
  static const small = LightsailContainerServicePower._(TfArgLiteral('small'));
  static const medium = LightsailContainerServicePower._(
    TfArgLiteral('medium'),
  );
  static const large = LightsailContainerServicePower._(TfArgLiteral('large'));
  static const xlarge = LightsailContainerServicePower._(
    TfArgLiteral('xlarge'),
  );

  static const List<LightsailContainerServicePower> values = [
    nano,
    micro,
    small,
    medium,
    large,
    xlarge,
  ];
}

/// Typed helper for the `private_registry_access` block of
/// `aws_lightsail_container_service` (derived from provider schema).
@immutable
final class LightsailContainerServicePrivateRegistryAccess {
  const LightsailContainerServicePrivateRegistryAccess({
    this.ecrImagePullerRole,
  });

  final LightsailContainerServiceEcrImagePullerRole? ecrImagePullerRole;

  @internal
  Map<String, Object?> encode() => {
    'ecr_image_puller_role': ?ecrImagePullerRole?.encode(),
  };
}

/// Typed helper for the `private_registry_access.ecr_image_puller_role` block of
/// `aws_lightsail_container_service` (derived from provider schema).
@immutable
final class LightsailContainerServiceEcrImagePullerRole {
  const LightsailContainerServiceEcrImagePullerRole({this.isActive});

  final TfArg<bool>? isActive;

  @internal
  Map<String, Object?> encode() => {'is_active': ?isActive?.toTfJson()};
}

/// Typed helper for the `public_domain_names` block of
/// `aws_lightsail_container_service` (derived from provider schema).
@immutable
final class LightsailContainerServicePublicDomainNames {
  const LightsailContainerServicePublicDomainNames({required this.certificate});

  final List<LightsailContainerServiceCertificate> certificate;

  @internal
  Map<String, Object?> encode() => {
    'certificate': [for (final e in certificate) e.encode()],
  };
}

/// Typed helper for the `public_domain_names.certificate` block of
/// `aws_lightsail_container_service` (derived from provider schema).
@immutable
final class LightsailContainerServiceCertificate {
  const LightsailContainerServiceCertificate({
    required this.certificateName,
    required this.domainNames,
  });

  final RefTo<AwsLightsailCertificate> certificateName;

  final TfArg<List<String>> domainNames;

  @internal
  Map<String, Object?> encode() => {
    'certificate_name': certificateName.encodeAs('name').toTfJson(),
    'domain_names': domainNames.toTfJson(),
  };
}

/// Factory wrapper for `aws_lightsail_container_service`.
final class AwsLightsailContainerService extends Resource {
  AwsLightsailContainerService(
    super.localName, {
    TfArg<bool>? isDisabled,
    required TfArg<String> name,
    required LightsailContainerServicePower power,
    TfArg<String>? region,
    required TfArg<num> scale,
    TfArg<Map<String, String>>? tags,
    LightsailContainerServicePrivateRegistryAccess? privateRegistryAccess,
    LightsailContainerServicePublicDomainNames? publicDomainNames,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'is_disabled': ?isDisabled,
           'name': name,
           'power': power,
           'region': ?region,
           'scale': scale,
           'tags': ?tags,
           if (privateRegistryAccess != null)
             'private_registry_access': TfArg.literal(
               privateRegistryAccess.encode(),
             ),
           if (publicDomainNames != null)
             'public_domain_names': TfArg.literal(publicDomainNames.encode()),
         },
       );

  static const String tfType = 'aws_lightsail_container_service';

  @override
  Set<String> get sensitiveFields => _awsLightsailContainerServiceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsLightsailContainerService>`.
  RefTo<AwsLightsailContainerService> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `availability_zone` attribute.
  TfRef<String> get availabilityZone =>
      TfRef.attribute<String>(this, 'availability_zone');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `power_id` attribute.
  TfRef<String> get powerId => TfRef.attribute<String>(this, 'power_id');

  /// Reference to `principal_arn` attribute.
  TfRef<String> get principalArn =>
      TfRef.attribute<String>(this, 'principal_arn');

  /// Reference to `private_domain_name` attribute.
  TfRef<String> get privateDomainName =>
      TfRef.attribute<String>(this, 'private_domain_name');

  /// Reference to `resource_type` attribute.
  TfRef<String> get resourceType =>
      TfRef.attribute<String>(this, 'resource_type');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `url` attribute.
  TfRef<String> get url => TfRef.attribute<String>(this, 'url');

  /// Reference to `is_disabled` attribute.
  TfRef<bool> get isDisabled => TfRef.attribute<bool>(this, 'is_disabled');

  /// Reference to `power` attribute.
  TfRef<String> get power => TfRef.attribute<String>(this, 'power');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `scale` attribute.
  TfRef<num> get scale => TfRef.attribute<num>(this, 'scale');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
