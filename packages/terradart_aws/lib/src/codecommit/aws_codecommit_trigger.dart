// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../codecommit/aws_codecommit_repository.dart'
    show AwsCodecommitRepository;

/// Sensitive field paths for `aws_codecommit_trigger`.
const Set<String> _awsCodecommitTriggerSensitive = <String>{};

/// Typed helper for the `trigger` block of
/// `aws_codecommit_trigger` (derived from provider schema).
@immutable
final class CodecommitTrigger {
  const CodecommitTrigger({
    this.branches,
    this.customData,
    required this.destinationArn,
    required this.events,
    required this.name,
  });

  final TfArg<List<String>>? branches;

  final TfArg<String>? customData;

  final TfArg<String> destinationArn;

  final List<CodecommitTriggerEvents> events;

  final TfArg<String> name;

  @internal
  Map<String, Object?> encode() => {
    'branches': ?branches?.toTfJson(),
    'custom_data': ?customData?.toTfJson(),
    'destination_arn': destinationArn.toTfJson(),
    'events': events.toTfJson(),
    'name': name.toTfJson(),
  };
}

/// `events` — derived from the provider schema description.
extension type const CodecommitTriggerEvents._(TfArg<String> _)
    implements TfArg<String> {
  CodecommitTriggerEvents.variable(String name) : this._(TfArg.variable(name));
  CodecommitTriggerEvents.expression(String template)
    : this._(TfArg.expression(template));
  const CodecommitTriggerEvents.arg(TfArg<String> arg) : this._(arg);
  CodecommitTriggerEvents.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const all = CodecommitTriggerEvents._(TfArgLiteral('all'));
  static const updateReference = CodecommitTriggerEvents._(
    TfArgLiteral('updateReference'),
  );
  static const createReference = CodecommitTriggerEvents._(
    TfArgLiteral('createReference'),
  );
  static const deleteReference = CodecommitTriggerEvents._(
    TfArgLiteral('deleteReference'),
  );

  static const List<CodecommitTriggerEvents> values = [
    all,
    updateReference,
    createReference,
    deleteReference,
  ];
}

/// Factory wrapper for `aws_codecommit_trigger`.
final class AwsCodecommitTrigger extends Resource {
  AwsCodecommitTrigger(
    super.localName, {
    TfArg<String>? region,
    required RefTo<AwsCodecommitRepository> repositoryName,
    required List<CodecommitTrigger> trigger,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'repository_name': repositoryName.encodeAs('repository_name'),
           'trigger': TfArg.literal([for (final e in trigger) e.encode()]),
         },
       );

  static const String tfType = 'aws_codecommit_trigger';

  @override
  Set<String> get sensitiveFields => _awsCodecommitTriggerSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsCodecommitTrigger>`.
  RefTo<AwsCodecommitTrigger> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `configuration_id` attribute.
  TfRef<String> get configurationId =>
      TfRef.attribute<String>(this, 'configuration_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `repository_name` attribute.
  TfRef<String> get repositoryName =>
      TfRef.attribute<String>(this, 'repository_name');
}
