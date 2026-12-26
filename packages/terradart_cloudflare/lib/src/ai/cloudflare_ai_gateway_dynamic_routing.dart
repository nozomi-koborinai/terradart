// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../ai/cloudflare_ai_gateway.dart' show CloudflareAiGateway;

/// Sensitive field paths for `cloudflare_ai_gateway_dynamic_routing`.
const Set<String> _cloudflareAiGatewayDynamicRoutingSensitive = <String>{};

/// Typed helper for the `elements` block of
/// `cloudflare_ai_gateway_dynamic_routing` (derived from provider schema).
@immutable
final class AiGatewayDynamicRoutingElements {
  const AiGatewayDynamicRoutingElements({
    required this.id,
    required this.type,
    required this.outputs,
    this.properties,
  });

  final TfArg<String> id;

  final AiGatewayDynamicRoutingType type;

  final AiGatewayDynamicRoutingOutputs outputs;

  final AiGatewayDynamicRoutingProperties? properties;

  @internal
  Map<String, Object?> encode() => {
    'id': id.toTfJson(),
    'type': type.toTfJson(),
    'outputs': outputs.encode(),
    'properties': ?properties?.encode(),
  };
}

/// `type` — derived from the provider schema description.
extension type const AiGatewayDynamicRoutingType._(TfArg<String> _)
    implements TfArg<String> {
  AiGatewayDynamicRoutingType.variable(String name)
    : this._(TfArg.variable(name));
  AiGatewayDynamicRoutingType.expression(String template)
    : this._(TfArg.expression(template));
  const AiGatewayDynamicRoutingType.arg(TfArg<String> arg) : this._(arg);

  static const start = AiGatewayDynamicRoutingType._(TfArgLiteral('start'));
  static const conditional = AiGatewayDynamicRoutingType._(
    TfArgLiteral('conditional'),
  );
  static const percentage = AiGatewayDynamicRoutingType._(
    TfArgLiteral('percentage'),
  );
  static const rate = AiGatewayDynamicRoutingType._(TfArgLiteral('rate'));
  static const model = AiGatewayDynamicRoutingType._(TfArgLiteral('model'));
  static const end = AiGatewayDynamicRoutingType._(TfArgLiteral('end'));

  static const List<AiGatewayDynamicRoutingType> values = [
    start,
    conditional,
    percentage,
    rate,
    model,
    end,
  ];
}

/// Typed helper for the `elements.outputs` block of
/// `cloudflare_ai_gateway_dynamic_routing` (derived from provider schema).
@immutable
final class AiGatewayDynamicRoutingOutputs {
  const AiGatewayDynamicRoutingOutputs({
    this.elementId,
    this.fallback,
    this.falseCase,
    this.next,
    this.success,
    this.trueCase,
  });

  final TfArg<String>? elementId;

  final AiGatewayDynamicRoutingFallback? fallback;

  final AiGatewayDynamicRoutingFalse? falseCase;

  final AiGatewayDynamicRoutingNext? next;

  final AiGatewayDynamicRoutingOutputsSuccess? success;

  final AiGatewayDynamicRoutingTrue? trueCase;

  @internal
  Map<String, Object?> encode() => {
    'element_id': ?elementId?.toTfJson(),
    'fallback': ?fallback?.encode(),
    'false': ?falseCase?.encode(),
    'next': ?next?.encode(),
    'success': ?success?.encode(),
    'true': ?trueCase?.encode(),
  };
}

/// Typed helper for the `elements.outputs.fallback` block of
/// `cloudflare_ai_gateway_dynamic_routing` (derived from provider schema).
@immutable
final class AiGatewayDynamicRoutingFallback {
  const AiGatewayDynamicRoutingFallback({required this.elementId});

  final TfArg<String> elementId;

  @internal
  Map<String, Object?> encode() => {'element_id': elementId.toTfJson()};
}

/// Typed helper for the `elements.outputs.false` block of
/// `cloudflare_ai_gateway_dynamic_routing` (derived from provider schema).
@immutable
final class AiGatewayDynamicRoutingFalse {
  const AiGatewayDynamicRoutingFalse({required this.elementId});

  final TfArg<String> elementId;

  @internal
  Map<String, Object?> encode() => {'element_id': elementId.toTfJson()};
}

/// Typed helper for the `elements.outputs.next` block of
/// `cloudflare_ai_gateway_dynamic_routing` (derived from provider schema).
@immutable
final class AiGatewayDynamicRoutingNext {
  const AiGatewayDynamicRoutingNext({required this.elementId});

  final TfArg<String> elementId;

  @internal
  Map<String, Object?> encode() => {'element_id': elementId.toTfJson()};
}

/// Typed helper for the `elements.outputs.success` block of
/// `cloudflare_ai_gateway_dynamic_routing` (derived from provider schema).
@immutable
final class AiGatewayDynamicRoutingOutputsSuccess {
  const AiGatewayDynamicRoutingOutputsSuccess({required this.elementId});

  final TfArg<String> elementId;

  @internal
  Map<String, Object?> encode() => {'element_id': elementId.toTfJson()};
}

/// Typed helper for the `elements.outputs.true` block of
/// `cloudflare_ai_gateway_dynamic_routing` (derived from provider schema).
@immutable
final class AiGatewayDynamicRoutingTrue {
  const AiGatewayDynamicRoutingTrue({required this.elementId});

  final TfArg<String> elementId;

  @internal
  Map<String, Object?> encode() => {'element_id': elementId.toTfJson()};
}

/// Typed helper for the `elements.properties` block of
/// `cloudflare_ai_gateway_dynamic_routing` (derived from provider schema).
@immutable
final class AiGatewayDynamicRoutingProperties {
  const AiGatewayDynamicRoutingProperties({
    this.aiGatewayDynamicRoutingProvider,
    this.conditions,
    this.key,
    this.limit,
    this.limitType,
    this.model,
    this.retries,
    this.timeout,
    this.window,
  });

  final TfArg<String>? aiGatewayDynamicRoutingProvider;

  final TfArg<String>? conditions;

  final TfArg<String>? key;

  final TfArg<num>? limit;

  final AiGatewayDynamicRoutingLimitType? limitType;

  final TfArg<String>? model;

  final TfArg<num>? retries;

  final TfArg<num>? timeout;

  final TfArg<num>? window;

  @internal
  Map<String, Object?> encode() => {
    'ai_gateway_dynamic_routing_provider': ?aiGatewayDynamicRoutingProvider
        ?.toTfJson(),
    'conditions': ?conditions?.toTfJson(),
    'key': ?key?.toTfJson(),
    'limit': ?limit?.toTfJson(),
    'limit_type': ?limitType?.toTfJson(),
    'model': ?model?.toTfJson(),
    'retries': ?retries?.toTfJson(),
    'timeout': ?timeout?.toTfJson(),
    'window': ?window?.toTfJson(),
  };
}

/// `limit_type` — derived from the provider schema description.
extension type const AiGatewayDynamicRoutingLimitType._(TfArg<String> _)
    implements TfArg<String> {
  AiGatewayDynamicRoutingLimitType.variable(String name)
    : this._(TfArg.variable(name));
  AiGatewayDynamicRoutingLimitType.expression(String template)
    : this._(TfArg.expression(template));
  const AiGatewayDynamicRoutingLimitType.arg(TfArg<String> arg) : this._(arg);

  static const count = AiGatewayDynamicRoutingLimitType._(
    TfArgLiteral('count'),
  );
  static const cost = AiGatewayDynamicRoutingLimitType._(TfArgLiteral('cost'));

  static const List<AiGatewayDynamicRoutingLimitType> values = [count, cost];
}

/// Factory wrapper for `cloudflare_ai_gateway_dynamic_routing`.
///
/// Accepted Permissions
///
/// - `AI Gateway Metadata Read` - `AI Gateway Read` - `AI Gateway Write` - `AI
/// Search Index Engine` - `Auto Rag Write Run Engine`
final class CloudflareAiGatewayDynamicRouting extends Resource {
  CloudflareAiGatewayDynamicRouting(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required RefTo<CloudflareAiGateway> gatewayId,
    required TfArg<String> name,
    required List<AiGatewayDynamicRoutingElements> elements,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'gateway_id': gatewayId.encodeAs('id'),
           'name': name,
           'elements': TfArg.literal([for (final e in elements) e.encode()]),
         },
       );

  static const String tfType = 'cloudflare_ai_gateway_dynamic_routing';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareAiGatewayDynamicRoutingSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareAiGatewayDynamicRouting>`.
  RefTo<CloudflareAiGatewayDynamicRouting> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `modified_at` attribute.
  TfRef<String> get modifiedAt => TfRef.attribute<String>(this, 'modified_at');

  /// Reference to `success` attribute.
  TfRef<bool> get success => TfRef.attribute<bool>(this, 'success');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `gateway_id` attribute.
  TfRef<String> get gatewayId => TfRef.attribute<String>(this, 'gateway_id');
}
