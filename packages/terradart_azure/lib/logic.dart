// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
/// Azure Resource Manager logic resources.
library;

export 'package:terradart_core/terradart_core.dart';

export 'src/data/azurerm_api_connection.dart' show DataAzurermApiConnection;
export 'src/data/azurerm_logic_app_integration_account.dart'
    show DataAzurermLogicAppIntegrationAccount;
export 'src/data/azurerm_logic_app_standard.dart'
    show DataAzurermLogicAppStandard;
export 'src/data/azurerm_logic_app_workflow.dart'
    show DataAzurermLogicAppWorkflow;
export 'src/logic/azurerm_api_connection.dart' show AzurermApiConnection;
export 'src/logic/azurerm_logic_app_action_custom.dart'
    show AzurermLogicAppActionCustom;
export 'src/logic/azurerm_logic_app_action_http.dart'
    show
        AzurermLogicAppActionHttp,
        LogicAppActionHttpActionResult,
        LogicAppActionHttpMethod,
        LogicAppActionHttpRunAfter;
export 'src/logic/azurerm_logic_app_integration_account.dart'
    show AzurermLogicAppIntegrationAccount, LogicAppIntegrationAccountSkuName;
export 'src/logic/azurerm_logic_app_integration_account_agreement.dart'
    show
        AzurermLogicAppIntegrationAccountAgreement,
        LogicAppIntegrationAccountAgreementGuestIdentity,
        LogicAppIntegrationAccountAgreementHostIdentity,
        LogicAppIntegrationAccountAgreementType;
export 'src/logic/azurerm_logic_app_integration_account_assembly.dart'
    show AzurermLogicAppIntegrationAccountAssembly;
export 'src/logic/azurerm_logic_app_integration_account_batch_configuration.dart'
    show
        AzurermLogicAppIntegrationAccountBatchConfiguration,
        LogicAppIntegrationAccountBatchConfigurationFrequency,
        LogicAppIntegrationAccountBatchConfigurationMonthly,
        LogicAppIntegrationAccountBatchConfigurationRecurrence,
        LogicAppIntegrationAccountBatchConfigurationReleaseCriteria,
        LogicAppIntegrationAccountBatchConfigurationSchedule,
        LogicAppIntegrationAccountBatchConfigurationWeekDays,
        LogicAppIntegrationAccountBatchConfigurationWeekday;
export 'src/logic/azurerm_logic_app_integration_account_certificate.dart'
    show
        AzurermLogicAppIntegrationAccountCertificate,
        LogicAppIntegrationAccountCertificateKeyVaultKey;
export 'src/logic/azurerm_logic_app_integration_account_map.dart'
    show
        AzurermLogicAppIntegrationAccountMap,
        LogicAppIntegrationAccountMapType;
export 'src/logic/azurerm_logic_app_integration_account_partner.dart'
    show
        AzurermLogicAppIntegrationAccountPartner,
        LogicAppIntegrationAccountPartnerBusinessIdentity;
export 'src/logic/azurerm_logic_app_integration_account_schema.dart'
    show AzurermLogicAppIntegrationAccountSchema;
export 'src/logic/azurerm_logic_app_integration_account_session.dart'
    show AzurermLogicAppIntegrationAccountSession;
export 'src/logic/azurerm_logic_app_standard.dart'
    show
        AzurermLogicAppStandard,
        LogicAppStandardAction,
        LogicAppStandardClientCertificateMode,
        LogicAppStandardConnectionString,
        LogicAppStandardConnectionStringType,
        LogicAppStandardCors,
        LogicAppStandardDotnetFrameworkVersion,
        LogicAppStandardFtpsState,
        LogicAppStandardIdentity,
        LogicAppStandardIdentityType,
        LogicAppStandardIpRestriction,
        LogicAppStandardIpRestrictionDefaultAction,
        LogicAppStandardMinTlsVersion,
        LogicAppStandardPublicNetworkAccess,
        LogicAppStandardScmIpRestriction,
        LogicAppStandardScmIpRestrictionDefaultAction,
        LogicAppStandardScmMinTlsVersion,
        LogicAppStandardScmType,
        LogicAppStandardSiteConfig,
        LogicAppStandardStorage,
        LogicAppStandardStorageAccountName,
        LogicAppStandardStorageKeyVaultSecretId;
export 'src/logic/azurerm_logic_app_trigger_custom.dart'
    show AzurermLogicAppTriggerCustom;
export 'src/logic/azurerm_logic_app_trigger_http_request.dart'
    show AzurermLogicAppTriggerHttpRequest, LogicAppTriggerHttpRequestMethod;
export 'src/logic/azurerm_logic_app_trigger_recurrence.dart'
    show
        AzurermLogicAppTriggerRecurrence,
        LogicAppTriggerRecurrenceFrequency,
        LogicAppTriggerRecurrenceOnTheseDays,
        LogicAppTriggerRecurrenceSchedule;
export 'src/logic/azurerm_logic_app_workflow.dart'
    show
        AzurermLogicAppWorkflow,
        LogicAppWorkflowAccessControl,
        LogicAppWorkflowAction,
        LogicAppWorkflowClaim,
        LogicAppWorkflowContent,
        LogicAppWorkflowIdentity,
        LogicAppWorkflowManagement,
        LogicAppWorkflowOpenAuthenticationPolicy,
        LogicAppWorkflowTrigger,
        LogicAppWorkflowType;
