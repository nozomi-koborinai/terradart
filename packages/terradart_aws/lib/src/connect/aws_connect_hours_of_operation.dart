// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../connect/aws_connect_instance.dart' show AwsConnectInstance;

/// Sensitive field paths for `aws_connect_hours_of_operation`.
const Set<String> _awsConnectHoursOfOperationSensitive = <String>{};

/// Typed helper for the `config` block of
/// `aws_connect_hours_of_operation` (derived from provider schema).
@immutable
final class ConnectHoursOfOperationConfig {
  const ConnectHoursOfOperationConfig({
    required this.day,
    required this.endTime,
    required this.startTime,
  });

  final ConnectHoursOfOperationDay day;

  final ConnectHoursOfOperationEndTime endTime;

  final ConnectHoursOfOperationStartTime startTime;

  @internal
  Map<String, Object?> encode() => {
    'day': day.toTfJson(),
    'end_time': endTime.encode(),
    'start_time': startTime.encode(),
  };
}

/// `day` — derived from the provider schema description.
extension type const ConnectHoursOfOperationDay._(TfArg<String> _)
    implements TfArg<String> {
  ConnectHoursOfOperationDay.variable(String name)
    : this._(TfArg.variable(name));
  ConnectHoursOfOperationDay.expression(String template)
    : this._(TfArg.expression(template));
  const ConnectHoursOfOperationDay.arg(TfArg<String> arg) : this._(arg);

  static const sunday = ConnectHoursOfOperationDay._(TfArgLiteral('SUNDAY'));
  static const monday = ConnectHoursOfOperationDay._(TfArgLiteral('MONDAY'));
  static const tuesday = ConnectHoursOfOperationDay._(TfArgLiteral('TUESDAY'));
  static const wednesday = ConnectHoursOfOperationDay._(
    TfArgLiteral('WEDNESDAY'),
  );
  static const thursday = ConnectHoursOfOperationDay._(
    TfArgLiteral('THURSDAY'),
  );
  static const friday = ConnectHoursOfOperationDay._(TfArgLiteral('FRIDAY'));
  static const saturday = ConnectHoursOfOperationDay._(
    TfArgLiteral('SATURDAY'),
  );

  static const List<ConnectHoursOfOperationDay> values = [
    sunday,
    monday,
    tuesday,
    wednesday,
    thursday,
    friday,
    saturday,
  ];
}

/// Typed helper for the `config.end_time` block of
/// `aws_connect_hours_of_operation` (derived from provider schema).
@immutable
final class ConnectHoursOfOperationEndTime {
  const ConnectHoursOfOperationEndTime({
    required this.hours,
    required this.minutes,
  });

  final TfArg<num> hours;

  final TfArg<num> minutes;

  @internal
  Map<String, Object?> encode() => {
    'hours': hours.toTfJson(),
    'minutes': minutes.toTfJson(),
  };
}

/// Typed helper for the `config.start_time` block of
/// `aws_connect_hours_of_operation` (derived from provider schema).
@immutable
final class ConnectHoursOfOperationStartTime {
  const ConnectHoursOfOperationStartTime({
    required this.hours,
    required this.minutes,
  });

  final TfArg<num> hours;

  final TfArg<num> minutes;

  @internal
  Map<String, Object?> encode() => {
    'hours': hours.toTfJson(),
    'minutes': minutes.toTfJson(),
  };
}

/// Factory wrapper for `aws_connect_hours_of_operation`.
final class AwsConnectHoursOfOperation extends Resource {
  AwsConnectHoursOfOperation(
    super.localName, {
    TfArg<String>? description,
    required RefTo<AwsConnectInstance> instanceId,
    required TfArg<String> name,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    required TfArg<String> timeZone,
    required List<ConnectHoursOfOperationConfig> config,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'instance_id': instanceId.encodeAs('id'),
           'name': name,
           'region': ?region,
           'tags': ?tags,
           'time_zone': timeZone,
           'config': TfArg.literal([for (final e in config) e.encode()]),
         },
       );

  static const String tfType = 'aws_connect_hours_of_operation';

  @override
  Set<String> get sensitiveFields => _awsConnectHoursOfOperationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsConnectHoursOfOperation>`.
  RefTo<AwsConnectHoursOfOperation> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `hours_of_operation_id` attribute.
  TfRef<String> get hoursOfOperationId =>
      TfRef.attribute<String>(this, 'hours_of_operation_id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `instance_id` attribute.
  TfRef<String> get instanceId => TfRef.attribute<String>(this, 'instance_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `time_zone` attribute.
  TfRef<String> get timeZone => TfRef.attribute<String>(this, 'time_zone');
}
