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
  const Apigatewayv2RoutingRuleAction({required this.invokeApi});

  final Apigatewayv2RoutingRuleInvokeApi invokeApi;

  @internal
  Map<String, Object?> encode() => {
    'invoke_api': [invokeApi.encode()],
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

/// Exactly one of `match_base_paths`, `match_headers` on the `condition` block of `aws_apigatewayv2_routing_rule`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.matchBasePaths(...)`.
sealed class Apigatewayv2RoutingRuleCondition {
  const Apigatewayv2RoutingRuleCondition();

  /// Sets `match_base_paths`.
  const factory Apigatewayv2RoutingRuleCondition.matchBasePaths(
    Apigatewayv2RoutingRuleMatchBasePaths matchBasePaths,
  ) = Apigatewayv2RoutingRuleConditionMatchBasePaths;

  /// Sets `match_headers`.
  const factory Apigatewayv2RoutingRuleCondition.matchHeaders(
    Apigatewayv2RoutingRuleMatchHeaders matchHeaders,
  ) = Apigatewayv2RoutingRuleConditionMatchHeaders;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [Apigatewayv2RoutingRuleCondition.matchBasePaths] choice: sets `match_base_paths`.
final class Apigatewayv2RoutingRuleConditionMatchBasePaths
    extends Apigatewayv2RoutingRuleCondition {
  const Apigatewayv2RoutingRuleConditionMatchBasePaths(this.matchBasePaths);

  final Apigatewayv2RoutingRuleMatchBasePaths matchBasePaths;

  @internal
  @override
  String get blockKey => 'match_base_paths';

  @internal
  @override
  Map<String, Object?> encode() => {
    'match_base_paths': [matchBasePaths.encode()],
  };
}

/// The [Apigatewayv2RoutingRuleCondition.matchHeaders] choice: sets `match_headers`.
final class Apigatewayv2RoutingRuleConditionMatchHeaders
    extends Apigatewayv2RoutingRuleCondition {
  const Apigatewayv2RoutingRuleConditionMatchHeaders(this.matchHeaders);

  final Apigatewayv2RoutingRuleMatchHeaders matchHeaders;

  @internal
  @override
  String get blockKey => 'match_headers';

  @internal
  @override
  Map<String, Object?> encode() => {
    'match_headers': [matchHeaders.encode()],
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
  const Apigatewayv2RoutingRuleMatchHeaders({required this.anyOf});

  final Apigatewayv2RoutingRuleAnyOf anyOf;

  @internal
  Map<String, Object?> encode() => {
    'any_of': [anyOf.encode()],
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
    required List<Apigatewayv2RoutingRuleAction> action,
    required List<Apigatewayv2RoutingRuleCondition> condition,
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
           'action': TfArg.literal([for (final e in action) e.encode()]),
           'condition': TfArg.literal([for (final e in condition) e.encode()]),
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
