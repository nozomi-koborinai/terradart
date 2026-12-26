// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_ecr_lifecycle_policy_document`.
const Set<String> _awsEcrLifecyclePolicyDocumentSensitive = <String>{};

/// Typed helper for the `rule` block of
/// `aws_ecr_lifecycle_policy_document` (derived from provider schema).
@immutable
final class DataEcrLifecyclePolicyDocumentRule {
  const DataEcrLifecyclePolicyDocumentRule({
    this.description,
    required this.priority,
    this.action,
    required this.selection,
  });

  final TfArg<String>? description;

  final TfArg<num> priority;

  final DataEcrLifecyclePolicyDocumentAction? action;

  final DataEcrLifecyclePolicyDocumentSelection selection;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'priority': priority.toTfJson(),
    if (action != null) 'action': [action!.encode()],
    'selection': [selection.encode()],
  };
}

/// Typed helper for the `rule.action` block of
/// `aws_ecr_lifecycle_policy_document` (derived from provider schema).
@immutable
final class DataEcrLifecyclePolicyDocumentAction {
  const DataEcrLifecyclePolicyDocumentAction({
    this.targetStorageClass,
    required this.type,
  });

  final DataEcrLifecyclePolicyDocumentTargetStorageClass? targetStorageClass;

  final DataEcrLifecyclePolicyDocumentType type;

  @internal
  Map<String, Object?> encode() => {
    'target_storage_class': ?targetStorageClass?.toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `target_storage_class` — derived from the provider schema description.
extension type const DataEcrLifecyclePolicyDocumentTargetStorageClass._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataEcrLifecyclePolicyDocumentTargetStorageClass.variable(String name)
    : this._(TfArg.variable(name));
  DataEcrLifecyclePolicyDocumentTargetStorageClass.expression(String template)
    : this._(TfArg.expression(template));
  const DataEcrLifecyclePolicyDocumentTargetStorageClass.arg(TfArg<String> arg)
    : this._(arg);

  static const archive = DataEcrLifecyclePolicyDocumentTargetStorageClass._(
    TfArgLiteral('archive'),
  );

  static const List<DataEcrLifecyclePolicyDocumentTargetStorageClass> values = [
    archive,
  ];
}

/// `type` — derived from the provider schema description.
extension type const DataEcrLifecyclePolicyDocumentType._(TfArg<String> _)
    implements TfArg<String> {
  DataEcrLifecyclePolicyDocumentType.variable(String name)
    : this._(TfArg.variable(name));
  DataEcrLifecyclePolicyDocumentType.expression(String template)
    : this._(TfArg.expression(template));
  const DataEcrLifecyclePolicyDocumentType.arg(TfArg<String> arg) : this._(arg);

  static const expire = DataEcrLifecyclePolicyDocumentType._(
    TfArgLiteral('expire'),
  );
  static const transition = DataEcrLifecyclePolicyDocumentType._(
    TfArgLiteral('transition'),
  );

  static const List<DataEcrLifecyclePolicyDocumentType> values = [
    expire,
    transition,
  ];
}

/// Typed helper for the `rule.selection` block of
/// `aws_ecr_lifecycle_policy_document` (derived from provider schema).
@immutable
final class DataEcrLifecyclePolicyDocumentSelection {
  const DataEcrLifecyclePolicyDocumentSelection({
    required this.countNumber,
    required this.countType,
    this.countUnit,
    this.storageClass,
    this.tagPatternList,
    this.tagPrefixList,
    required this.tagStatus,
  });

  final TfArg<num> countNumber;

  final DataEcrLifecyclePolicyDocumentCountType countType;

  final TfArg<String>? countUnit;

  final DataEcrLifecyclePolicyDocumentStorageClass? storageClass;

  final TfArg<List<String>>? tagPatternList;

  final TfArg<List<String>>? tagPrefixList;

  final DataEcrLifecyclePolicyDocumentTagStatus tagStatus;

  @internal
  Map<String, Object?> encode() => {
    'count_number': countNumber.toTfJson(),
    'count_type': countType.toTfJson(),
    'count_unit': ?countUnit?.toTfJson(),
    'storage_class': ?storageClass?.toTfJson(),
    'tag_pattern_list': ?tagPatternList?.toTfJson(),
    'tag_prefix_list': ?tagPrefixList?.toTfJson(),
    'tag_status': tagStatus.toTfJson(),
  };
}

/// `count_type` — derived from the provider schema description.
extension type const DataEcrLifecyclePolicyDocumentCountType._(TfArg<String> _)
    implements TfArg<String> {
  DataEcrLifecyclePolicyDocumentCountType.variable(String name)
    : this._(TfArg.variable(name));
  DataEcrLifecyclePolicyDocumentCountType.expression(String template)
    : this._(TfArg.expression(template));
  const DataEcrLifecyclePolicyDocumentCountType.arg(TfArg<String> arg)
    : this._(arg);

  static const imageCountMoreThan = DataEcrLifecyclePolicyDocumentCountType._(
    TfArgLiteral('imageCountMoreThan'),
  );
  static const sinceImagePulled = DataEcrLifecyclePolicyDocumentCountType._(
    TfArgLiteral('sinceImagePulled'),
  );
  static const sinceImagePushed = DataEcrLifecyclePolicyDocumentCountType._(
    TfArgLiteral('sinceImagePushed'),
  );
  static const sinceImageTransitioned =
      DataEcrLifecyclePolicyDocumentCountType._(
        TfArgLiteral('sinceImageTransitioned'),
      );

  static const List<DataEcrLifecyclePolicyDocumentCountType> values = [
    imageCountMoreThan,
    sinceImagePulled,
    sinceImagePushed,
    sinceImageTransitioned,
  ];
}

/// `storage_class` — derived from the provider schema description.
extension type const DataEcrLifecyclePolicyDocumentStorageClass._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataEcrLifecyclePolicyDocumentStorageClass.variable(String name)
    : this._(TfArg.variable(name));
  DataEcrLifecyclePolicyDocumentStorageClass.expression(String template)
    : this._(TfArg.expression(template));
  const DataEcrLifecyclePolicyDocumentStorageClass.arg(TfArg<String> arg)
    : this._(arg);

  static const archive = DataEcrLifecyclePolicyDocumentStorageClass._(
    TfArgLiteral('archive'),
  );
  static const standard = DataEcrLifecyclePolicyDocumentStorageClass._(
    TfArgLiteral('standard'),
  );

  static const List<DataEcrLifecyclePolicyDocumentStorageClass> values = [
    archive,
    standard,
  ];
}

/// `tag_status` — derived from the provider schema description.
extension type const DataEcrLifecyclePolicyDocumentTagStatus._(TfArg<String> _)
    implements TfArg<String> {
  DataEcrLifecyclePolicyDocumentTagStatus.variable(String name)
    : this._(TfArg.variable(name));
  DataEcrLifecyclePolicyDocumentTagStatus.expression(String template)
    : this._(TfArg.expression(template));
  const DataEcrLifecyclePolicyDocumentTagStatus.arg(TfArg<String> arg)
    : this._(arg);

  static const any = DataEcrLifecyclePolicyDocumentTagStatus._(
    TfArgLiteral('any'),
  );
  static const tagged = DataEcrLifecyclePolicyDocumentTagStatus._(
    TfArgLiteral('tagged'),
  );
  static const untagged = DataEcrLifecyclePolicyDocumentTagStatus._(
    TfArgLiteral('untagged'),
  );

  static const List<DataEcrLifecyclePolicyDocumentTagStatus> values = [
    any,
    tagged,
    untagged,
  ];
}

/// Factory wrapper for `aws_ecr_lifecycle_policy_document`.
final class DataAwsEcrLifecyclePolicyDocument extends Data {
  DataAwsEcrLifecyclePolicyDocument(
    super.localName, {
    required List<DataEcrLifecyclePolicyDocumentRule> rule,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'rule': TfArg.literal([for (final e in rule) e.encode()]),
         },
       );

  static const String tfType = 'aws_ecr_lifecycle_policy_document';

  @override
  Set<String> get sensitiveFields => _awsEcrLifecyclePolicyDocumentSensitive;

  /// Reference to `json` attribute.
  TfRef<String> get json => TfRef.attribute<String>(this, 'json');
}
