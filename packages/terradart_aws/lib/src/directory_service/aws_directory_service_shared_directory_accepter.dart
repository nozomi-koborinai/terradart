// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../directory_service/aws_directory_service_shared_directory.dart'
    show AwsDirectoryServiceSharedDirectory;

/// Sensitive field paths for `aws_directory_service_shared_directory_accepter`.
const Set<String> _awsDirectoryServiceSharedDirectoryAccepterSensitive =
    <String>{};

/// Factory wrapper for `aws_directory_service_shared_directory_accepter`.
final class AwsDirectoryServiceSharedDirectoryAccepter extends Resource {
  AwsDirectoryServiceSharedDirectoryAccepter(
    super.localName, {
    TfArg<String>? region,
    required RefTo<AwsDirectoryServiceSharedDirectory> sharedDirectoryId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'shared_directory_id': sharedDirectoryId.encodeAs(
             'shared_directory_id',
           ),
         },
       );

  static const String tfType =
      'aws_directory_service_shared_directory_accepter';

  @override
  Set<String> get sensitiveFields =>
      _awsDirectoryServiceSharedDirectoryAccepterSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDirectoryServiceSharedDirectoryAccepter>`.
  RefTo<AwsDirectoryServiceSharedDirectoryAccepter> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `method` attribute.
  TfRef<String> get method => TfRef.attribute<String>(this, 'method');

  /// Reference to `notes` attribute.
  TfRef<String> get notes => TfRef.attribute<String>(this, 'notes');

  /// Reference to `owner_account_id` attribute.
  TfRef<String> get ownerAccountId =>
      TfRef.attribute<String>(this, 'owner_account_id');

  /// Reference to `owner_directory_id` attribute.
  TfRef<String> get ownerDirectoryId =>
      TfRef.attribute<String>(this, 'owner_directory_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `shared_directory_id` attribute.
  TfRef<String> get sharedDirectoryId =>
      TfRef.attribute<String>(this, 'shared_directory_id');
}
