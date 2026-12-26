// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../elastic_beanstalk/aws_elastic_beanstalk_application.dart'
    show AwsElasticBeanstalkApplication;
import '../s3/aws_s3_bucket.dart' show AwsS3Bucket;
import '../s3/aws_s3_object.dart' show AwsS3Object;

/// Sensitive field paths for `aws_elastic_beanstalk_application_version`.
const Set<String> _awsElasticBeanstalkApplicationVersionSensitive = <String>{};

/// Factory wrapper for `aws_elastic_beanstalk_application_version`.
final class AwsElasticBeanstalkApplicationVersion extends Resource {
  AwsElasticBeanstalkApplicationVersion(
    super.localName, {
    required RefTo<AwsElasticBeanstalkApplication> application,
    required RefTo<AwsS3Bucket> bucket,
    TfArg<String>? description,
    TfArg<bool>? forceDelete,
    required RefTo<AwsS3Object> key,
    required TfArg<String> name,
    TfArg<bool>? process,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'application': application.encodeAs('name'),
           'bucket': bucket.encodeAs('id'),
           'description': ?description,
           'force_delete': ?forceDelete,
           'key': key.encodeAs('key'),
           'name': name,
           'process': ?process,
           'region': ?region,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_elastic_beanstalk_application_version';

  @override
  Set<String> get sensitiveFields =>
      _awsElasticBeanstalkApplicationVersionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsElasticBeanstalkApplicationVersion>`.
  RefTo<AwsElasticBeanstalkApplicationVersion> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `application` attribute.
  TfRef<String> get application => TfRef.attribute<String>(this, 'application');

  /// Reference to `bucket` attribute.
  TfRef<String> get bucket => TfRef.attribute<String>(this, 'bucket');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `force_delete` attribute.
  TfRef<bool> get forceDelete => TfRef.attribute<bool>(this, 'force_delete');

  /// Reference to `key` attribute.
  TfRef<String> get key => TfRef.attribute<String>(this, 'key');

  /// Reference to `process` attribute.
  TfRef<bool> get process => TfRef.attribute<bool>(this, 'process');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
