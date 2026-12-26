// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../data_share/azurerm_data_share_account.dart'
    show AzurermDataShareAccount;

/// Sensitive field paths for `azurerm_data_share`.
const Set<String> _azurermDataShareSensitive = <String>{};

/// Data Share enum for `kind`.
extension type const DataShareKind._(TfArg<String> _) implements TfArg<String> {
  DataShareKind.variable(String name) : this._(TfArg.variable(name));
  DataShareKind.expression(String template)
    : this._(TfArg.expression(template));
  const DataShareKind.arg(TfArg<String> arg) : this._(arg);

  static const copybased = DataShareKind._(TfArgLiteral('CopyBased'));
  static const inplace = DataShareKind._(TfArgLiteral('InPlace'));

  static const List<DataShareKind> values = [copybased, inplace];
}

/// Typed helper for the `snapshot_schedule` block of
/// `azurerm_data_share` (derived from provider schema).
@immutable
final class DataShareSnapshotSchedule {
  const DataShareSnapshotSchedule({
    required this.name,
    required this.recurrence,
    required this.startTime,
  });

  final TfArg<String> name;

  final DataShareRecurrence recurrence;

  final TfArg<String> startTime;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'recurrence': recurrence.toTfJson(),
    'start_time': startTime.toTfJson(),
  };
}

/// `recurrence` — derived from the provider schema description.
extension type const DataShareRecurrence._(TfArg<String> _)
    implements TfArg<String> {
  DataShareRecurrence.variable(String name) : this._(TfArg.variable(name));
  DataShareRecurrence.expression(String template)
    : this._(TfArg.expression(template));
  const DataShareRecurrence.arg(TfArg<String> arg) : this._(arg);

  static const day = DataShareRecurrence._(TfArgLiteral('Day'));
  static const hour = DataShareRecurrence._(TfArgLiteral('Hour'));

  static const List<DataShareRecurrence> values = [day, hour];
}

/// Factory wrapper for `azurerm_data_share`.
///
/// Manages a Data Share.
final class AzurermDataShare extends Resource {
  AzurermDataShare(
    super.localName, {
    required RefTo<AzurermDataShareAccount> accountId,
    TfArg<String>? description,
    required DataShareKind kind,
    required TfArg<String> name,
    TfArg<String>? terms,
    DataShareSnapshotSchedule? snapshotSchedule,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'description': ?description,
           'kind': kind,
           'name': name,
           'terms': ?terms,
           if (snapshotSchedule != null)
             'snapshot_schedule': TfArg.literal(snapshotSchedule.encode()),
         },
       );

  static const String tfType = 'azurerm_data_share';

  @override
  Set<String> get sensitiveFields => _azurermDataShareSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermDataShare>`.
  RefTo<AzurermDataShare> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `kind` attribute.
  TfRef<String> get kindAttr => TfRef.attribute<String>(this, 'kind');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `terms` attribute.
  TfRef<String> get terms => TfRef.attribute<String>(this, 'terms');
}
