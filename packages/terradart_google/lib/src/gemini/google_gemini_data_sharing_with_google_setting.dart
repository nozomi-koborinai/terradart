// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `google_gemini_data_sharing_with_google_setting`.
const Set<String> _googleGeminiDataSharingWithGoogleSettingSensitive =
    <String>{};

/// Factory wrapper for `google_gemini_data_sharing_with_google_setting`.
///
/// The resource for managing DataSharingWithGoogle settings for Admin Control.
///
/// Gemini for Google Cloud **data-sharing-with-Google** Admin Control setting.
///
/// Project/location config that toggles whether Gemini products may share
/// usage data with Google (GA and Preview independently). Creating the
/// setting alone does not call Gemini models or incur token SKUs.
///
/// Enable `cloudaicompanion.googleapis.com` via [GoogleProjectService]
/// before apply.
///
/// Example:
/// ```dart
/// GoogleGeminiDataSharingWithGoogleSetting(
///   'sharing',
///   dataSharingWithGoogleSettingId: TfArg.literal('terradart-sharing'),
///   location: TfArg.literal('global'),
///   enableDataSharing: TfArg.literal(false),
///   enablePreviewDataSharing: TfArg.literal(false),
/// );
/// ```
final class GoogleGeminiDataSharingWithGoogleSetting extends Resource {
  GoogleGeminiDataSharingWithGoogleSetting(
    super.localName, {
    required TfArg<String> dataSharingWithGoogleSettingId,
    TfArg<String>? location,
    TfArg<bool>? enableDataSharing,
    TfArg<bool>? enablePreviewDataSharing,
    TfArg<Map<String, String>>? labels,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'data_sharing_with_google_setting_id':
               dataSharingWithGoogleSettingId,
           'location': ?location,
           'enable_data_sharing': ?enableDataSharing,
           'enable_preview_data_sharing': ?enablePreviewDataSharing,
           'labels': ?labels,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_gemini_data_sharing_with_google_setting';

  @override
  Set<String> get sensitiveFields =>
      _googleGeminiDataSharingWithGoogleSettingSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleGeminiDataSharingWithGoogleSetting>`.
  RefTo<GoogleGeminiDataSharingWithGoogleSetting> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `data_sharing_with_google_setting_id` attribute.
  TfRef<String> get dataSharingWithGoogleSettingId =>
      TfRef.attribute<String>(this, 'data_sharing_with_google_setting_id');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `enable_data_sharing` attribute.
  TfRef<bool> get enableDataSharing =>
      TfRef.attribute<bool>(this, 'enable_data_sharing');

  /// Reference to `enable_preview_data_sharing` attribute.
  TfRef<bool> get enablePreviewDataSharing =>
      TfRef.attribute<bool>(this, 'enable_preview_data_sharing');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
