// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../api_gateway/aws_api_gateway_rest_api.dart' show AwsApiGatewayRestApi;
import '../api_gateway/aws_api_gateway_stage.dart' show AwsApiGatewayStage;

/// Sensitive field paths for `aws_apigatewayv2_routing_rule`.
const Set<String> _awsApigatewayv2RoutingRuleSensitive = <String>{};

/// Typed helper for the `action` block of
/// `aws_apigatewayv2_routing_rule` (derived from provider schema).
@immutable
final class Apigatewayv2RoutingRuleAction {
  const Apigatewayv2RoutingRuleAction({this.invokeApi});

  final List<Apigatewayv2RoutingRuleInvokeApi>? invokeApi;

  @internal
  Map<String, Object?> encode() => {
    if (invokeApi != null)
      'invoke_api': [for (final e in invokeApi!) e.encode()],
  };
}

/// Typed helper for the `action.invoke_api` block of
/// `aws_apigatewayv2_routing_rule` (derived from provider schema).
@immutable
final class Apigatewayv2RoutingRuleInvokeApi {
  const Apigatewayv2RoutingRuleInvokeApi({
    required this.apiId,
    required this.stage,
    this.stripBasePath,
  });

  final RefTo<AwsApiGatewayRestApi> apiId;

  final RefTo<AwsApiGatewayStage> stage;

  final TfArg<bool>? stripBasePath;

  @internal
  Map<String, Object?> encode() => {
    'api_id': apiId.encodeAs('id').toTfJson(),
    'stage': stage.encodeAs('stage_name').toTfJson(),
    'strip_base_path': ?stripBasePath?.toTfJson(),
  };
}

/// Typed helper for the `condition` block of
/// `aws_apigatewayv2_routing_rule` (derived from provider schema).
@immutable
final class Apigatewayv2RoutingRuleCondition {
  const Apigatewayv2RoutingRuleCondition({
    this.matchBasePaths,
    this.matchHeaders,
  });

  final List<Apigatewayv2RoutingRuleMatchBasePaths>? matchBasePaths;

  final List<Apigatewayv2RoutingRuleMatchHeaders>? matchHeaders;

  @internal
  Map<String, Object?> encode() => {
    if (matchBasePaths != null)
      'match_base_paths': [for (final e in matchBasePaths!) e.encode()],
    if (matchHeaders != null)
      'match_headers': [for (final e in matchHeaders!) e.encode()],
  };
}

/// Typed helper for the `condition.match_base_paths` block of
/// `aws_apigatewayv2_routing_rule` (derived from provider schema).
@immutable
final class Apigatewayv2RoutingRuleMatchBasePaths {
  const Apigatewayv2RoutingRuleMatchBasePaths({required this.anyOf});

  final TfArg<List<String>> anyOf;

  @internal
  Map<String, Object?> encode() => {'any_of': anyOf.toTfJson()};
}

/// Typed helper for the `condition.match_headers` block of
/// `aws_apigatewayv2_routing_rule` (derived from provider schema).
@immutable
final class Apigatewayv2RoutingRuleMatchHeaders {
  const Apigatewayv2RoutingRuleMatchHeaders({this.anyOf});

  final List<Apigatewayv2RoutingRuleAnyOf>? anyOf;

  @internal
  Map<String, Object?> encode() => {
    if (anyOf != null) 'any_of': [for (final e in anyOf!) e.encode()],
  };
}

/// Typed helper for the `condition.match_headers.any_of` block of
/// `aws_apigatewayv2_routing_rule` (derived from provider schema).
@immutable
final class Apigatewayv2RoutingRuleAnyOf {
  const Apigatewayv2RoutingRuleAnyOf({
    required this.header,
    required this.valueGlob,
  });

  final TfArg<String> header;

  final TfArg<String> valueGlob;

  @internal
  Map<String, Object?> encode() => {
    'header': header.toTfJson(),
    'value_glob': valueGlob.toTfJson(),
  };
}

/// Factory wrapper for `aws_apigatewayv2_routing_rule`.
final class AwsApigatewayv2RoutingRule extends Resource {
  AwsApigatewayv2RoutingRule(
    super.localName, {
    required TfArg<String> domainName,
    required TfArg<num> priority,
    TfArg<String>? region,
    List<Apigatewayv2RoutingRuleAction>? action,
    List<Apigatewayv2RoutingRuleCondition>? condition,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'domain_name': domainName,
           'priority': priority,
           'region': ?region,
           if (action != null)
             'action': TfArg.literal([for (final e in action) e.encode()]),
           if (condition != null)
             'condition': TfArg.literal([
               for (final e in condition) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_apigatewayv2_routing_rule';

  @override
  Set<String> get sensitiveFields => _awsApigatewayv2RoutingRuleSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsApigatewayv2RoutingRule>`.
  RefTo<AwsApigatewayv2RoutingRule> get ref => RefTo.of(this);

  /// Reference to `routing_rule_arn` attribute.
  TfRef<String> get routingRuleArn =>
      TfRef.attribute<String>(this, 'routing_rule_arn');

  /// Reference to `routing_rule_id` attribute.
  TfRef<String> get routingRuleId =>
      TfRef.attribute<String>(this, 'routing_rule_id');

  /// Reference to `domain_name` attribute.
  TfRef<String> get domainName => TfRef.attribute<String>(this, 'domain_name');

  /// Reference to `priority` attribute.
  TfRef<num> get priority => TfRef.attribute<num>(this, 'priority');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
