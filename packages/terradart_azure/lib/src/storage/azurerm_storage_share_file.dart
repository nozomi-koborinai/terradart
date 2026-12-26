// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../storage/azurerm_storage_share_directory.dart'
    show AzurermStorageShareDirectory;

/// Sensitive field paths for `azurerm_storage_share_file`.
const Set<String> _azurermStorageShareFileSensitive = <String>{};

/// At most one of `source`, `source_content` on `azurerm_storage_share_file`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.source(...)`.
sealed class StorageShareFileSource {
  const StorageShareFileSource();

  /// Sets `source`.
  const factory StorageShareFileSource.source(TfArg<String> source) =
      StorageShareFileSourceChoice;

  /// Sets `source_content`.
  const factory StorageShareFileSource.sourceContent(
    TfArg<String> sourceContent,
  ) = StorageShareFileSourceContent;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [StorageShareFileSource.source] choice: sets `source`.
final class StorageShareFileSourceChoice extends StorageShareFileSource {
  const StorageShareFileSourceChoice(this.source);

  final TfArg<String> source;

  @internal
  @override
  String get blockKey => 'source';

  @internal
  @override
  Map<String, Object?> encode() => {'source': source.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'source': source};
}

/// The [StorageShareFileSource.sourceContent] choice: sets `source_content`.
final class StorageShareFileSourceContent extends StorageShareFileSource {
  const StorageShareFileSourceContent(this.sourceContent);

  final TfArg<String> sourceContent;

  @internal
  @override
  String get blockKey => 'source_content';

  @internal
  @override
  Map<String, Object?> encode() => {'source_content': sourceContent.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'source_content': sourceContent};
}

/// Factory wrapper for `azurerm_storage_share_file`.
///
/// Manages a File within an Azure Storage File Share.
final class AzurermStorageShareFile extends Resource {
  AzurermStorageShareFile(
    super.localName, {
    TfArg<String>? contentDisposition,
    TfArg<String>? contentEncoding,
    TfArg<String>? contentMd5,
    TfArg<String>? contentType,
    TfArg<Map<String, String>>? metadata,
    required TfArg<String> name,
    RefTo<AzurermStorageShareDirectory>? path,
    StorageShareFileSource? source,
    required TfArg<String> storageShareUrl,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'content_disposition': ?contentDisposition,
           'content_encoding': ?contentEncoding,
           'content_md5': ?contentMd5,
           'content_type': ?contentType,
           'metadata': ?metadata,
           'name': name,
           'path': ?path?.encodeAs('name'),
           ...?source?.argMap,
           'storage_share_url': storageShareUrl,
         },
       );

  static const String tfType = 'azurerm_storage_share_file';

  @override
  Set<String> get sensitiveFields => _azurermStorageShareFileSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermStorageShareFile>`.
  RefTo<AzurermStorageShareFile> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `content_length` attribute.
  TfRef<num> get contentLength => TfRef.attribute<num>(this, 'content_length');

  /// Reference to `content_disposition` attribute.
  TfRef<String> get contentDisposition =>
      TfRef.attribute<String>(this, 'content_disposition');

  /// Reference to `content_encoding` attribute.
  TfRef<String> get contentEncoding =>
      TfRef.attribute<String>(this, 'content_encoding');

  /// Reference to `content_md5` attribute.
  TfRef<String> get contentMd5 => TfRef.attribute<String>(this, 'content_md5');

  /// Reference to `content_type` attribute.
  TfRef<String> get contentType =>
      TfRef.attribute<String>(this, 'content_type');

  /// Reference to `metadata` attribute.
  TfRef<Map<String, String>> get metadata =>
      TfRef.attribute<Map<String, String>>(this, 'metadata');

  /// Reference to `path` attribute.
  TfRef<String> get path => TfRef.attribute<String>(this, 'path');

  /// Reference to `source` attribute.
  TfRef<String> get source => TfRef.attribute<String>(this, 'source');

  /// Reference to `source_content` attribute.
  TfRef<String> get sourceContent =>
      TfRef.attribute<String>(this, 'source_content');

  /// Reference to `storage_share_url` attribute.
  TfRef<String> get storageShareUrl =>
      TfRef.attribute<String>(this, 'storage_share_url');
}
