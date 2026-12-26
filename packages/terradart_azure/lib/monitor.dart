// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
/// Azure Resource Manager monitor resources.
library;

export 'package:terradart_core/terradart_core.dart';

export 'src/data/azurerm_monitor_action_group.dart'
    show DataAzurermMonitorActionGroup;
export 'src/data/azurerm_monitor_data_collection_endpoint.dart'
    show DataAzurermMonitorDataCollectionEndpoint;
export 'src/data/azurerm_monitor_data_collection_rule.dart'
    show DataAzurermMonitorDataCollectionRule;
export 'src/data/azurerm_monitor_diagnostic_categories.dart'
    show DataAzurermMonitorDiagnosticCategories;
export 'src/data/azurerm_monitor_scheduled_query_rules_alert.dart'
    show DataAzurermMonitorScheduledQueryRulesAlert;
export 'src/data/azurerm_monitor_scheduled_query_rules_log.dart'
    show DataAzurermMonitorScheduledQueryRulesLog;
export 'src/data/azurerm_monitor_workspace.dart'
    show DataAzurermMonitorWorkspace;
export 'src/monitor/azurerm_monitor_aad_diagnostic_setting.dart'
    show
        AzurermMonitorAadDiagnosticSetting,
        MonitorAadDiagnosticSettingEnabledLog;
export 'src/monitor/azurerm_monitor_action_group.dart'
    show
        AzurermMonitorActionGroup,
        MonitorActionGroupAadAuth,
        MonitorActionGroupArmRoleReceiver,
        MonitorActionGroupAutomationRunbookReceiver,
        MonitorActionGroupAzureAppPushReceiver,
        MonitorActionGroupAzureFunctionReceiver,
        MonitorActionGroupEmailReceiver,
        MonitorActionGroupEventHubReceiver,
        MonitorActionGroupItsmReceiver,
        MonitorActionGroupLogicAppReceiver,
        MonitorActionGroupSmsReceiver,
        MonitorActionGroupVoiceReceiver,
        MonitorActionGroupWebhookReceiver;
export 'src/monitor/azurerm_monitor_activity_log_alert.dart'
    show
        AzurermMonitorActivityLogAlert,
        MonitorActivityLogAlertAction,
        MonitorActivityLogAlertCategory,
        MonitorActivityLogAlertCriteria,
        MonitorActivityLogAlertCriteriaLevel,
        MonitorActivityLogAlertCriteriaLevelChoice,
        MonitorActivityLogAlertCriteriaLevelLevels,
        MonitorActivityLogAlertCurrent,
        MonitorActivityLogAlertDetail,
        MonitorActivityLogAlertDetailCaller,
        MonitorActivityLogAlertDetailResourceHealth,
        MonitorActivityLogAlertDetailServiceHealth,
        MonitorActivityLogAlertEvents,
        MonitorActivityLogAlertLevel,
        MonitorActivityLogAlertLevels,
        MonitorActivityLogAlertPrevious,
        MonitorActivityLogAlertReason,
        MonitorActivityLogAlertRecommendationCategory,
        MonitorActivityLogAlertRecommendationImpact,
        MonitorActivityLogAlertResourceGroup,
        MonitorActivityLogAlertResourceGroupChoice,
        MonitorActivityLogAlertResourceGroupResourceGroups,
        MonitorActivityLogAlertResourceHealth,
        MonitorActivityLogAlertResourceId,
        MonitorActivityLogAlertResourceIdChoice,
        MonitorActivityLogAlertResourceIdResourceIds,
        MonitorActivityLogAlertResourceProvider,
        MonitorActivityLogAlertResourceProviderChoice,
        MonitorActivityLogAlertResourceProviderResourceProviders,
        MonitorActivityLogAlertResourceType,
        MonitorActivityLogAlertResourceTypeChoice,
        MonitorActivityLogAlertResourceTypeResourceTypes,
        MonitorActivityLogAlertServiceHealth,
        MonitorActivityLogAlertStatus,
        MonitorActivityLogAlertStatusChoice,
        MonitorActivityLogAlertStatusStatuses,
        MonitorActivityLogAlertSub,
        MonitorActivityLogAlertSubStatus,
        MonitorActivityLogAlertSubStatuses;
export 'src/monitor/azurerm_monitor_alert_processing_rule_action_group.dart'
    show
        AzurermMonitorAlertProcessingRuleActionGroup,
        MonitorAlertProcessingRuleActionGroupAlertContext,
        MonitorAlertProcessingRuleActionGroupAlertContextOperator,
        MonitorAlertProcessingRuleActionGroupAlertRuleId,
        MonitorAlertProcessingRuleActionGroupAlertRuleName,
        MonitorAlertProcessingRuleActionGroupCondition,
        MonitorAlertProcessingRuleActionGroupConditionDescription,
        MonitorAlertProcessingRuleActionGroupDaily,
        MonitorAlertProcessingRuleActionGroupMonitorCondition,
        MonitorAlertProcessingRuleActionGroupMonitorConditionOperator,
        MonitorAlertProcessingRuleActionGroupMonitorConditionValues,
        MonitorAlertProcessingRuleActionGroupMonitorService,
        MonitorAlertProcessingRuleActionGroupMonitorServiceValues,
        MonitorAlertProcessingRuleActionGroupMonthly,
        MonitorAlertProcessingRuleActionGroupRecurrence,
        MonitorAlertProcessingRuleActionGroupSchedule,
        MonitorAlertProcessingRuleActionGroupSeverity,
        MonitorAlertProcessingRuleActionGroupSeverityValues,
        MonitorAlertProcessingRuleActionGroupSignalType,
        MonitorAlertProcessingRuleActionGroupSignalTypeValues,
        MonitorAlertProcessingRuleActionGroupTargetResource,
        MonitorAlertProcessingRuleActionGroupTargetResourceGroup,
        MonitorAlertProcessingRuleActionGroupTargetResourceType,
        MonitorAlertProcessingRuleActionGroupWeekly;
export 'src/monitor/azurerm_monitor_alert_processing_rule_suppression.dart'
    show
        AzurermMonitorAlertProcessingRuleSuppression,
        MonitorAlertProcessingRuleSuppressionAlertContext,
        MonitorAlertProcessingRuleSuppressionAlertContextOperator,
        MonitorAlertProcessingRuleSuppressionAlertRuleId,
        MonitorAlertProcessingRuleSuppressionAlertRuleName,
        MonitorAlertProcessingRuleSuppressionCondition,
        MonitorAlertProcessingRuleSuppressionConditionDescription,
        MonitorAlertProcessingRuleSuppressionDaily,
        MonitorAlertProcessingRuleSuppressionMonitorCondition,
        MonitorAlertProcessingRuleSuppressionMonitorConditionOperator,
        MonitorAlertProcessingRuleSuppressionMonitorConditionValues,
        MonitorAlertProcessingRuleSuppressionMonitorService,
        MonitorAlertProcessingRuleSuppressionMonitorServiceValues,
        MonitorAlertProcessingRuleSuppressionMonthly,
        MonitorAlertProcessingRuleSuppressionRecurrence,
        MonitorAlertProcessingRuleSuppressionSchedule,
        MonitorAlertProcessingRuleSuppressionSeverity,
        MonitorAlertProcessingRuleSuppressionSeverityValues,
        MonitorAlertProcessingRuleSuppressionSignalType,
        MonitorAlertProcessingRuleSuppressionSignalTypeValues,
        MonitorAlertProcessingRuleSuppressionTargetResource,
        MonitorAlertProcessingRuleSuppressionTargetResourceGroup,
        MonitorAlertProcessingRuleSuppressionTargetResourceType,
        MonitorAlertProcessingRuleSuppressionWeekly;
export 'src/monitor/azurerm_monitor_alert_prometheus_rule_group.dart'
    show
        AzurermMonitorAlertPrometheusRuleGroup,
        MonitorAlertPrometheusRuleGroupAction,
        MonitorAlertPrometheusRuleGroupAlertResolution,
        MonitorAlertPrometheusRuleGroupRule;
export 'src/monitor/azurerm_monitor_autoscale_setting.dart'
    show
        AzurermMonitorAutoscaleSetting,
        MonitorAutoscaleSettingCapacity,
        MonitorAutoscaleSettingDays,
        MonitorAutoscaleSettingDimensions,
        MonitorAutoscaleSettingDimensionsOperator,
        MonitorAutoscaleSettingDirection,
        MonitorAutoscaleSettingEmail,
        MonitorAutoscaleSettingFixedDate,
        MonitorAutoscaleSettingMetricTrigger,
        MonitorAutoscaleSettingNotification,
        MonitorAutoscaleSettingOperator,
        MonitorAutoscaleSettingPredictive,
        MonitorAutoscaleSettingProfile,
        MonitorAutoscaleSettingRecurrence,
        MonitorAutoscaleSettingRule,
        MonitorAutoscaleSettingScaleAction,
        MonitorAutoscaleSettingScaleMode,
        MonitorAutoscaleSettingStatistic,
        MonitorAutoscaleSettingTimeAggregation,
        MonitorAutoscaleSettingType,
        MonitorAutoscaleSettingWebhook;
export 'src/monitor/azurerm_monitor_data_collection_endpoint.dart'
    show
        AzurermMonitorDataCollectionEndpoint,
        MonitorDataCollectionEndpointKind;
export 'src/monitor/azurerm_monitor_data_collection_rule.dart'
    show
        AzurermMonitorDataCollectionRule,
        MonitorDataCollectionRuleAzureMonitorMetrics,
        MonitorDataCollectionRuleColumn,
        MonitorDataCollectionRuleColumnType,
        MonitorDataCollectionRuleDataFlow,
        MonitorDataCollectionRuleDataImport,
        MonitorDataCollectionRuleDataSources,
        MonitorDataCollectionRuleDestinations,
        MonitorDataCollectionRuleEventHub,
        MonitorDataCollectionRuleEventHubDataSource,
        MonitorDataCollectionRuleEventHubDirect,
        MonitorDataCollectionRuleExtension,
        MonitorDataCollectionRuleFacilityNames,
        MonitorDataCollectionRuleFormat,
        MonitorDataCollectionRuleIdentity,
        MonitorDataCollectionRuleIisLog,
        MonitorDataCollectionRuleKind,
        MonitorDataCollectionRuleLabel,
        MonitorDataCollectionRuleLabelIncludeFilter,
        MonitorDataCollectionRuleLogAnalytics,
        MonitorDataCollectionRuleLogFile,
        MonitorDataCollectionRuleLogLevels,
        MonitorDataCollectionRuleMonitorAccount,
        MonitorDataCollectionRulePerformanceCounter,
        MonitorDataCollectionRulePlatformTelemetry,
        MonitorDataCollectionRulePrometheusForwarder,
        MonitorDataCollectionRuleRecordStartTimestampFormat,
        MonitorDataCollectionRuleSettings,
        MonitorDataCollectionRuleStorageBlob,
        MonitorDataCollectionRuleStorageBlobDirect,
        MonitorDataCollectionRuleStorageTableDirect,
        MonitorDataCollectionRuleStreamDeclaration,
        MonitorDataCollectionRuleStreams,
        MonitorDataCollectionRuleSyslog,
        MonitorDataCollectionRuleText,
        MonitorDataCollectionRuleType,
        MonitorDataCollectionRuleWindowsEventLog,
        MonitorDataCollectionRuleWindowsFirewallLog;
export 'src/monitor/azurerm_monitor_data_collection_rule_association.dart'
    show
        AzurermMonitorDataCollectionRuleAssociation,
        MonitorDataCollectionRuleAssociationDataCollection,
        MonitorDataCollectionRuleAssociationDataCollectionEndpointId,
        MonitorDataCollectionRuleAssociationDataCollectionRuleId;
export 'src/monitor/azurerm_monitor_diagnostic_setting.dart'
    show
        AzurermMonitorDiagnosticSetting,
        MonitorDiagnosticSettingEnabledLog,
        MonitorDiagnosticSettingEnabledMetric,
        MonitorDiagnosticSettingLogAnalyticsDestinationType;
export 'src/monitor/azurerm_monitor_metric_alert.dart'
    show
        AzurermMonitorMetricAlert,
        MonitorMetricAlertAction,
        MonitorMetricAlertAggregation,
        MonitorMetricAlertApplicationInsightsWebTestLocationAvailabilityCriteria,
        MonitorMetricAlertCriteria,
        MonitorMetricAlertCriteriaOperator,
        MonitorMetricAlertDimension,
        MonitorMetricAlertDimensionOperator,
        MonitorMetricAlertDynamicCriteria,
        MonitorMetricAlertDynamicCriteriaOperator,
        MonitorMetricAlertFrequency,
        MonitorMetricAlertSensitivity,
        MonitorMetricAlertSignal,
        MonitorMetricAlertSignalApplicationInsightsWebTestLocationAvailabilityCriteria,
        MonitorMetricAlertSignalCriteria,
        MonitorMetricAlertSignalDynamicCriteria,
        MonitorMetricAlertWindowSize;
export 'src/monitor/azurerm_monitor_private_link_scope.dart'
    show
        AzurermMonitorPrivateLinkScope,
        MonitorPrivateLinkScopeIngestionAccessMode,
        MonitorPrivateLinkScopeQueryAccessMode;
export 'src/monitor/azurerm_monitor_private_link_scoped_service.dart'
    show AzurermMonitorPrivateLinkScopedService;
export 'src/monitor/azurerm_monitor_scheduled_query_rules_alert.dart'
    show
        AzurermMonitorScheduledQueryRulesAlert,
        MonitorScheduledQueryRulesAlertAction,
        MonitorScheduledQueryRulesAlertMetricTrigger,
        MonitorScheduledQueryRulesAlertMetricTriggerType,
        MonitorScheduledQueryRulesAlertOperator,
        MonitorScheduledQueryRulesAlertQueryType,
        MonitorScheduledQueryRulesAlertResolution,
        MonitorScheduledQueryRulesAlertResolutionAutoMitigationEnabled,
        MonitorScheduledQueryRulesAlertResolutionThrottling,
        MonitorScheduledQueryRulesAlertTrigger;
export 'src/monitor/azurerm_monitor_scheduled_query_rules_alert_v2.dart'
    show
        AzurermMonitorScheduledQueryRulesAlertV2,
        MonitorScheduledQueryRulesAlertV2Action,
        MonitorScheduledQueryRulesAlertV2Criteria,
        MonitorScheduledQueryRulesAlertV2Dimension,
        MonitorScheduledQueryRulesAlertV2DimensionOperator,
        MonitorScheduledQueryRulesAlertV2EvaluationFrequency,
        MonitorScheduledQueryRulesAlertV2FailingPeriods,
        MonitorScheduledQueryRulesAlertV2Identity,
        MonitorScheduledQueryRulesAlertV2MuteActionsAfterAlertDuration,
        MonitorScheduledQueryRulesAlertV2Operator,
        MonitorScheduledQueryRulesAlertV2QueryTimeRangeOverride,
        MonitorScheduledQueryRulesAlertV2TimeAggregationMethod,
        MonitorScheduledQueryRulesAlertV2Type,
        MonitorScheduledQueryRulesAlertV2WindowDuration;
export 'src/monitor/azurerm_monitor_scheduled_query_rules_log.dart'
    show
        AzurermMonitorScheduledQueryRulesLog,
        MonitorScheduledQueryRulesLogCriteria,
        MonitorScheduledQueryRulesLogDimension,
        MonitorScheduledQueryRulesLogOperator;
export 'src/monitor/azurerm_monitor_smart_detector_alert_rule.dart'
    show
        AzurermMonitorSmartDetectorAlertRule,
        MonitorSmartDetectorAlertRuleActionGroup,
        MonitorSmartDetectorAlertRuleDetectorType,
        MonitorSmartDetectorAlertRuleSeverity;
export 'src/monitor/azurerm_monitor_workspace.dart'
    show AzurermMonitorWorkspace;
