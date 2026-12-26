// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../lambda/aws_lambda_function.dart' show AwsLambdaFunction;

/// Sensitive field paths for `aws_pinpoint_app`.
const Set<String> _awsPinpointAppSensitive = <String>{};

/// At most one of `name`, `name_prefix` on `aws_pinpoint_app`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.name(...)`.
sealed class PinpointAppName {
  const PinpointAppName();

  /// Sets `name`.
  const factory PinpointAppName.name(TfArg<String> name) =
      PinpointAppNameChoice;

  /// Sets `name_prefix`.
  const factory PinpointAppName.namePrefix(TfArg<String> namePrefix) =
      PinpointAppNamePrefix;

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

/// The [PinpointAppName.name] choice: sets `name`.
final class PinpointAppNameChoice extends PinpointAppName {
  const PinpointAppNameChoice(this.name);

  final TfArg<String> name;

  @internal
  @override
  String get blockKey => 'name';

  @internal
  @override
  Map<String, Object?> encode() => {'name': name.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'name': name};
}

/// The [PinpointAppName.namePrefix] choice: sets `name_prefix`.
final class PinpointAppNamePrefix extends PinpointAppName {
  const PinpointAppNamePrefix(this.namePrefix);

  final TfArg<String> namePrefix;

  @internal
  @override
  String get blockKey => 'name_prefix';

  @internal
  @override
  Map<String, Object?> encode() => {'name_prefix': namePrefix.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'name_prefix': namePrefix};
}

/// Typed helper for the `campaign_hook` block of
/// `aws_pinpoint_app` (derived from provider schema).
@immutable
final class PinpointAppCampaignHook {
  const PinpointAppCampaignHook({
    this.lambdaFunctionName,
    this.mode,
    this.webUrl,
  });

  final RefTo<AwsLambdaFunction>? lambdaFunctionName;

  final PinpointAppMode? mode;

  final TfArg<String>? webUrl;

  @internal
  Map<String, Object?> encode() => {
    'lambda_function_name': ?lambdaFunctionName?.encodeAs('arn').toTfJson(),
    'mode': ?mode?.toTfJson(),
    'web_url': ?webUrl?.toTfJson(),
  };
}

/// `mode` — derived from the provider schema description.
extension type const PinpointAppMode._(TfArg<String> _)
    implements TfArg<String> {
  PinpointAppMode.variable(String name) : this._(TfArg.variable(name));
  PinpointAppMode.expression(String template)
    : this._(TfArg.expression(template));
  const PinpointAppMode.arg(TfArg<String> arg) : this._(arg);

  static const delivery = PinpointAppMode._(TfArgLiteral('DELIVERY'));
  static const filter = PinpointAppMode._(TfArgLiteral('FILTER'));

  static const List<PinpointAppMode> values = [delivery, filter];
}

/// Typed helper for the `limits` block of
/// `aws_pinpoint_app` (derived from provider schema).
@immutable
final class PinpointAppLimits {
  const PinpointAppLimits({
    this.daily,
    this.maximumDuration,
    this.messagesPerSecond,
    this.total,
  });

  final TfArg<num>? daily;

  final TfArg<num>? maximumDuration;

  final TfArg<num>? messagesPerSecond;

  final TfArg<num>? total;

  @internal
  Map<String, Object?> encode() => {
    'daily': ?daily?.toTfJson(),
    'maximum_duration': ?maximumDuration?.toTfJson(),
    'messages_per_second': ?messagesPerSecond?.toTfJson(),
    'total': ?total?.toTfJson(),
  };
}

/// Typed helper for the `quiet_time` block of
/// `aws_pinpoint_app` (derived from provider schema).
@immutable
final class PinpointAppQuietTime {
  const PinpointAppQuietTime({this.end, this.start});

  final TfArg<String>? end;

  final TfArg<String>? start;

  @internal
  Map<String, Object?> encode() => {
    'end': ?end?.toTfJson(),
    'start': ?start?.toTfJson(),
  };
}

/// Factory wrapper for `aws_pinpoint_app`.
final class AwsPinpointApp extends Resource {
  AwsPinpointApp(
    super.localName, {
    PinpointAppName? name,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    PinpointAppCampaignHook? campaignHook,
    PinpointAppLimits? limits,
    PinpointAppQuietTime? quietTime,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...?name?.argMap,
           'region': ?region,
           'tags': ?tags,
           if (campaignHook != null)
             'campaign_hook': TfArg.literal(campaignHook.encode()),
           if (limits != null) 'limits': TfArg.literal(limits.encode()),
           if (quietTime != null)
             'quiet_time': TfArg.literal(quietTime.encode()),
         },
       );

  static const String tfType = 'aws_pinpoint_app';

  @override
  Set<String> get sensitiveFields => _awsPinpointAppSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsPinpointApp>`.
  RefTo<AwsPinpointApp> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `application_id` attribute.
  TfRef<String> get applicationId =>
      TfRef.attribute<String>(this, 'application_id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `name_prefix` attribute.
  TfRef<String> get namePrefix => TfRef.attribute<String>(this, 'name_prefix');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
