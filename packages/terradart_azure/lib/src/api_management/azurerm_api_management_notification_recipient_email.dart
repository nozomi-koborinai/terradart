// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../api_management/azurerm_api_management.dart'
    show AzurermApiManagement;

/// Sensitive field paths for `azurerm_api_management_notification_recipient_email`.
const Set<String> _azurermApiManagementNotificationRecipientEmailSensitive =
    <String>{};

/// Api Management Notification Recipient Email Notification enum for `notification_type`.
extension type const ApiManagementNotificationRecipientEmailNotificationType._(
  TfArg<String> _
)
    implements TfArg<String> {
  ApiManagementNotificationRecipientEmailNotificationType.variable(String name)
    : this._(TfArg.variable(name));
  ApiManagementNotificationRecipientEmailNotificationType.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const ApiManagementNotificationRecipientEmailNotificationType.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const accountClosedPublisher =
      ApiManagementNotificationRecipientEmailNotificationType._(
        TfArgLiteral('AccountClosedPublisher'),
      );
  static const bcc = ApiManagementNotificationRecipientEmailNotificationType._(
    TfArgLiteral('BCC'),
  );
  static const newApplicationNotificationMessage =
      ApiManagementNotificationRecipientEmailNotificationType._(
        TfArgLiteral('NewApplicationNotificationMessage'),
      );
  static const newIssuePublisherNotificationMessage =
      ApiManagementNotificationRecipientEmailNotificationType._(
        TfArgLiteral('NewIssuePublisherNotificationMessage'),
      );
  static const purchasePublisherNotificationMessage =
      ApiManagementNotificationRecipientEmailNotificationType._(
        TfArgLiteral('PurchasePublisherNotificationMessage'),
      );
  static const quotaLimitApproachingPublisherNotificationMessage =
      ApiManagementNotificationRecipientEmailNotificationType._(
        TfArgLiteral('QuotaLimitApproachingPublisherNotificationMessage'),
      );
  static const requestPublisherNotificationMessage =
      ApiManagementNotificationRecipientEmailNotificationType._(
        TfArgLiteral('RequestPublisherNotificationMessage'),
      );

  static const List<ApiManagementNotificationRecipientEmailNotificationType>
  values = [
    accountClosedPublisher,
    bcc,
    newApplicationNotificationMessage,
    newIssuePublisherNotificationMessage,
    purchasePublisherNotificationMessage,
    quotaLimitApproachingPublisherNotificationMessage,
    requestPublisherNotificationMessage,
  ];
}

/// Factory wrapper for `azurerm_api_management_notification_recipient_email`.
final class AzurermApiManagementNotificationRecipientEmail extends Resource {
  AzurermApiManagementNotificationRecipientEmail(
    super.localName, {
    required RefTo<AzurermApiManagement> apiManagementId,
    required TfArg<String> email,
    required ApiManagementNotificationRecipientEmailNotificationType
    notificationType,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'api_management_id': apiManagementId.encodeAs('id'),
           'email': email,
           'notification_type': notificationType,
         },
       );

  static const String tfType =
      'azurerm_api_management_notification_recipient_email';

  @override
  Set<String> get sensitiveFields =>
      _azurermApiManagementNotificationRecipientEmailSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermApiManagementNotificationRecipientEmail>`.
  RefTo<AzurermApiManagementNotificationRecipientEmail> get ref =>
      RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `api_management_id` attribute.
  TfRef<String> get apiManagementId =>
      TfRef.attribute<String>(this, 'api_management_id');

  /// Reference to `email` attribute.
  TfRef<String> get email => TfRef.attribute<String>(this, 'email');

  /// Reference to `notification_type` attribute.
  TfRef<String> get notificationType =>
      TfRef.attribute<String>(this, 'notification_type');
}
