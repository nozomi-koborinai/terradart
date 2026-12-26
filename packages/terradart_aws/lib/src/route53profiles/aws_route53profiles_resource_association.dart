// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../route53profiles/aws_route53profiles_profile.dart'
    show AwsRoute53profilesProfile;

/// Sensitive field paths for `aws_route53profiles_resource_association`.
const Set<String> _awsRoute53profilesResourceAssociationSensitive = <String>{};

/// Factory wrapper for `aws_route53profiles_resource_association`.
final class AwsRoute53profilesResourceAssociation extends Resource {
  AwsRoute53profilesResourceAssociation(
    super.localName, {
    required TfArg<String> name,
    required RefTo<AwsRoute53profilesProfile> profileId,
    TfArg<String>? region,
    required TfArg<String> resourceArn,
    TfArg<String>? resourceProperties,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'profile_id': profileId.encodeAs('id'),
           'region': ?region,
           'resource_arn': resourceArn,
           'resource_properties': ?resourceProperties,
         },
       );

  static const String tfType = 'aws_route53profiles_resource_association';

  @override
  Set<String> get sensitiveFields =>
      _awsRoute53profilesResourceAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsRoute53profilesResourceAssociation>`.
  RefTo<AwsRoute53profilesResourceAssociation> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `owner_id` attribute.
  TfRef<String> get ownerId => TfRef.attribute<String>(this, 'owner_id');

  /// Reference to `resource_type` attribute.
  TfRef<String> get resourceType =>
      TfRef.attribute<String>(this, 'resource_type');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `status_message` attribute.
  TfRef<String> get statusMessage =>
      TfRef.attribute<String>(this, 'status_message');

  /// Reference to `profile_id` attribute.
  TfRef<String> get profileId => TfRef.attribute<String>(this, 'profile_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `resource_arn` attribute.
  TfRef<String> get resourceArn =>
      TfRef.attribute<String>(this, 'resource_arn');

  /// Reference to `resource_properties` attribute.
  TfRef<String> get resourceProperties =>
      TfRef.attribute<String>(this, 'resource_properties');
}
