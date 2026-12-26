// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_advisor_recommendations`.
const Set<String> _azurermAdvisorRecommendationsSensitive = <String>{};

/// Data Advisor Recommendations Filter By enum for `filter_by_category`.
extension type const DataAdvisorRecommendationsFilterByCategory._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataAdvisorRecommendationsFilterByCategory.variable(String name)
    : this._(TfArg.variable(name));
  DataAdvisorRecommendationsFilterByCategory.expression(String template)
    : this._(TfArg.expression(template));
  const DataAdvisorRecommendationsFilterByCategory.arg(TfArg<String> arg)
    : this._(arg);
  DataAdvisorRecommendationsFilterByCategory.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const cost = DataAdvisorRecommendationsFilterByCategory._(
    TfArgLiteral('Cost'),
  );
  static const highAvailability = DataAdvisorRecommendationsFilterByCategory._(
    TfArgLiteral('HighAvailability'),
  );
  static const operationalExcellence =
      DataAdvisorRecommendationsFilterByCategory._(
        TfArgLiteral('OperationalExcellence'),
      );
  static const performance = DataAdvisorRecommendationsFilterByCategory._(
    TfArgLiteral('Performance'),
  );
  static const security = DataAdvisorRecommendationsFilterByCategory._(
    TfArgLiteral('Security'),
  );

  static const List<DataAdvisorRecommendationsFilterByCategory> values = [
    cost,
    highAvailability,
    operationalExcellence,
    performance,
    security,
  ];
}

/// Factory wrapper for `azurerm_advisor_recommendations`.
///
/// Use this data source to access information about an existing Advisor
/// Recommendations.
final class DataAzurermAdvisorRecommendations extends Data {
  DataAzurermAdvisorRecommendations(
    super.localName, {
    List<DataAdvisorRecommendationsFilterByCategory>? filterByCategory,
    TfArg<List<String>>? filterByRecommendationTypeGuids,
    List<RefTo<AzurermResourceGroup>>? filterByResourceGroups,
    TfArg<List<String>>? filterByResourceIds,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'filter_by_category': ?filterByCategory?.encode(),
           'filter_by_recommendation_type_guids':
               ?filterByRecommendationTypeGuids,
           'filter_by_resource_groups': ?filterByResourceGroups?.encodeAs(
             'name',
           ),
           'filter_by_resource_ids': ?filterByResourceIds,
         },
       );

  static const String tfType = 'azurerm_advisor_recommendations';

  @override
  Set<String> get sensitiveFields => _azurermAdvisorRecommendationsSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `recommendations` attribute.
  TfRef<List<Map<String, Object?>>> get recommendations =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'recommendations');

  /// Reference to `filter_by_category` attribute.
  TfRef<List<String>> get filterByCategory =>
      TfRef.attribute<List<String>>(this, 'filter_by_category');

  /// Reference to `filter_by_recommendation_type_guids` attribute.
  TfRef<List<String>> get filterByRecommendationTypeGuids =>
      TfRef.attribute<List<String>>(
        this,
        'filter_by_recommendation_type_guids',
      );

  /// Reference to `filter_by_resource_groups` attribute.
  TfRef<List<String>> get filterByResourceGroups =>
      TfRef.attribute<List<String>>(this, 'filter_by_resource_groups');

  /// Reference to `filter_by_resource_ids` attribute.
  TfRef<List<String>> get filterByResourceIds =>
      TfRef.attribute<List<String>>(this, 'filter_by_resource_ids');
}
