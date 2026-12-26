// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../appmesh/aws_appmesh_mesh.dart' show AwsAppmeshMesh;
import '../appmesh/aws_appmesh_virtual_gateway.dart';

/// Sensitive field paths for `aws_appmesh_virtual_gateway`.
const Set<String> _awsAppmeshVirtualGatewaySensitive = <String>{};

/// Factory wrapper for `aws_appmesh_virtual_gateway`.
final class DataAwsAppmeshVirtualGateway extends Data {
  DataAwsAppmeshVirtualGateway(
    super.localName, {
    required RefTo<AwsAppmeshMesh> meshName,
    required TfArg<String> name,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'mesh_name': meshName.encodeAs('name'),
           'name': name,
           'region': ?region,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_appmesh_virtual_gateway';

  @override
  Set<String> get sensitiveFields => _awsAppmeshVirtualGatewaySensitive;

  /// A reference to the `aws_appmesh_virtual_gateway` this data source reads, for
  /// arguments typed `RefTo<AwsAppmeshVirtualGateway>`.
  RefTo<AwsAppmeshVirtualGateway> get ref => refAs<AwsAppmeshVirtualGateway>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `created_date` attribute.
  TfRef<String> get createdDate =>
      TfRef.attribute<String>(this, 'created_date');

  /// Reference to `last_updated_date` attribute.
  TfRef<String> get lastUpdatedDate =>
      TfRef.attribute<String>(this, 'last_updated_date');

  /// Reference to `mesh_owner` attribute.
  TfRef<String> get meshOwner => TfRef.attribute<String>(this, 'mesh_owner');

  /// Reference to `resource_owner` attribute.
  TfRef<String> get resourceOwner =>
      TfRef.attribute<String>(this, 'resource_owner');

  /// Reference to `spec` attribute.
  TfRef<List<Map<String, Object?>>> get spec =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'spec');

  /// Reference to `mesh_name` attribute.
  TfRef<String> get meshName => TfRef.attribute<String>(this, 'mesh_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
