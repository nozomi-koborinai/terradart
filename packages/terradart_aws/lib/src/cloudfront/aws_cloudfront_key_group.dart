// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../cloudfront/aws_cloudfront_public_key.dart'
    show AwsCloudfrontPublicKey;

/// Sensitive field paths for `aws_cloudfront_key_group`.
const Set<String> _awsCloudfrontKeyGroupSensitive = <String>{};

/// Factory wrapper for `aws_cloudfront_key_group`.
final class AwsCloudfrontKeyGroup extends Resource {
  AwsCloudfrontKeyGroup(
    super.localName, {
    TfArg<String>? comment,
    required TfArg<List<RefTo<AwsCloudfrontPublicKey>>> items,
    required TfArg<String> name,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'comment': ?comment,
           'items': items.encodeAs('id'),
           'name': name,
         },
       );

  static const String tfType = 'aws_cloudfront_key_group';

  @override
  Set<String> get sensitiveFields => _awsCloudfrontKeyGroupSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsCloudfrontKeyGroup>`.
  RefTo<AwsCloudfrontKeyGroup> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `comment` attribute.
  TfRef<String> get comment => TfRef.attribute<String>(this, 'comment');

  /// Reference to `items` attribute.
  TfRef<List<String>> get items => TfRef.attribute<List<String>>(this, 'items');
}
