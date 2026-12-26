// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../application_insights/azurerm_application_insights.dart'
    show AzurermApplicationInsights;

/// Sensitive field paths for `azurerm_application_insights_analytics_item`.
const Set<String> _azurermApplicationInsightsAnalyticsItemSensitive =
    <String>{};

/// Application Insights Analytics Item enum for `scope`.
extension type const ApplicationInsightsAnalyticsItemScope._(TfArg<String> _)
    implements TfArg<String> {
  ApplicationInsightsAnalyticsItemScope.variable(String name)
    : this._(TfArg.variable(name));
  ApplicationInsightsAnalyticsItemScope.expression(String template)
    : this._(TfArg.expression(template));
  const ApplicationInsightsAnalyticsItemScope.arg(TfArg<String> arg)
    : this._(arg);

  static const shared = ApplicationInsightsAnalyticsItemScope._(
    TfArgLiteral('shared'),
  );
  static const user = ApplicationInsightsAnalyticsItemScope._(
    TfArgLiteral('user'),
  );

  static const List<ApplicationInsightsAnalyticsItemScope> values = [
    shared,
    user,
  ];
}

/// Application Insights Analytics Item enum for `type`.
extension type const ApplicationInsightsAnalyticsItemType._(TfArg<String> _)
    implements TfArg<String> {
  ApplicationInsightsAnalyticsItemType.variable(String name)
    : this._(TfArg.variable(name));
  ApplicationInsightsAnalyticsItemType.expression(String template)
    : this._(TfArg.expression(template));
  const ApplicationInsightsAnalyticsItemType.arg(TfArg<String> arg)
    : this._(arg);

  static const query = ApplicationInsightsAnalyticsItemType._(
    TfArgLiteral('query'),
  );
  static const function = ApplicationInsightsAnalyticsItemType._(
    TfArgLiteral('function'),
  );
  static const folder = ApplicationInsightsAnalyticsItemType._(
    TfArgLiteral('folder'),
  );
  static const recent = ApplicationInsightsAnalyticsItemType._(
    TfArgLiteral('recent'),
  );

  static const List<ApplicationInsightsAnalyticsItemType> values = [
    query,
    function,
    folder,
    recent,
  ];
}

/// Factory wrapper for `azurerm_application_insights_analytics_item`.
///
/// Manages an Application Insights Analytics Item component.
final class AzurermApplicationInsightsAnalyticsItem extends Resource {
  AzurermApplicationInsightsAnalyticsItem(
    super.localName, {
    required RefTo<AzurermApplicationInsights> applicationInsightsId,
    required TfArg<String> content,
    TfArg<String>? functionAlias,
    required TfArg<String> name,
    required ApplicationInsightsAnalyticsItemScope scope,
    required ApplicationInsightsAnalyticsItemType type,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'application_insights_id': applicationInsightsId.encodeAs('id'),
           'content': content,
           'function_alias': ?functionAlias,
           'name': name,
           'scope': scope,
           'type': type,
         },
       );

  static const String tfType = 'azurerm_application_insights_analytics_item';

  @override
  Set<String> get sensitiveFields =>
      _azurermApplicationInsightsAnalyticsItemSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermApplicationInsightsAnalyticsItem>`.
  RefTo<AzurermApplicationInsightsAnalyticsItem> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `time_created` attribute.
  TfRef<String> get timeCreated =>
      TfRef.attribute<String>(this, 'time_created');

  /// Reference to `time_modified` attribute.
  TfRef<String> get timeModified =>
      TfRef.attribute<String>(this, 'time_modified');

  /// Reference to `version` attribute.
  TfRef<String> get version => TfRef.attribute<String>(this, 'version');

  /// Reference to `application_insights_id` attribute.
  TfRef<String> get applicationInsightsId =>
      TfRef.attribute<String>(this, 'application_insights_id');

  /// Reference to `content` attribute.
  TfRef<String> get content => TfRef.attribute<String>(this, 'content');

  /// Reference to `function_alias` attribute.
  TfRef<String> get functionAlias =>
      TfRef.attribute<String>(this, 'function_alias');

  /// Reference to `scope` attribute.
  TfRef<String> get scope => TfRef.attribute<String>(this, 'scope');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');
}
