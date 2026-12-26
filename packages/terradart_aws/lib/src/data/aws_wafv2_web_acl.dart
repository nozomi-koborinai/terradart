// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../wafv2/aws_wafv2_web_acl.dart';

/// Sensitive field paths for `aws_wafv2_web_acl`.
const Set<String> _awsWafv2WebAclSensitive = <String>{};

/// Data Wafv2 Web Acl enum for `scope`.
extension type const DataWafv2WebAclScope._(TfArg<String> _)
    implements TfArg<String> {
  DataWafv2WebAclScope.variable(String name) : this._(TfArg.variable(name));
  DataWafv2WebAclScope.expression(String template)
    : this._(TfArg.expression(template));
  const DataWafv2WebAclScope.arg(TfArg<String> arg) : this._(arg);

  static const cloudfront = DataWafv2WebAclScope._(TfArgLiteral('CLOUDFRONT'));
  static const regional = DataWafv2WebAclScope._(TfArgLiteral('REGIONAL'));

  static const List<DataWafv2WebAclScope> values = [cloudfront, regional];
}

/// Exactly one of `name`, `resource_arn` on `data.aws_wafv2_web_acl`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.name(...)`.
sealed class DataWafv2WebAclLookup {
  const DataWafv2WebAclLookup();

  /// Sets `name`.
  const factory DataWafv2WebAclLookup.name(TfArg<String> name) =
      DataWafv2WebAclLookupName;

  /// Sets `resource_arn`.
  const factory DataWafv2WebAclLookup.resourceArn(TfArg<String> resourceArn) =
      DataWafv2WebAclLookupResourceArn;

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

/// The [DataWafv2WebAclLookup.name] choice: sets `name`.
final class DataWafv2WebAclLookupName extends DataWafv2WebAclLookup {
  const DataWafv2WebAclLookupName(this.name);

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

/// The [DataWafv2WebAclLookup.resourceArn] choice: sets `resource_arn`.
final class DataWafv2WebAclLookupResourceArn extends DataWafv2WebAclLookup {
  const DataWafv2WebAclLookupResourceArn(this.resourceArn);

  final TfArg<String> resourceArn;

  @internal
  @override
  String get blockKey => 'resource_arn';

  @internal
  @override
  Map<String, Object?> encode() => {'resource_arn': resourceArn.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'resource_arn': resourceArn};
}

/// Factory wrapper for `aws_wafv2_web_acl`.
final class DataAwsWafv2WebAcl extends Data {
  DataAwsWafv2WebAcl(
    super.localName, {
    required DataWafv2WebAclLookup lookup,
    TfArg<String>? region,
    required DataWafv2WebAclScope scope,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...lookup.argMap, 'region': ?region, 'scope': scope},
       );

  static const String tfType = 'aws_wafv2_web_acl';

  @override
  Set<String> get sensitiveFields => _awsWafv2WebAclSensitive;

  /// A reference to the `aws_wafv2_web_acl` this data source reads, for
  /// arguments typed `RefTo<AwsWafv2WebAcl>`.
  RefTo<AwsWafv2WebAcl> get ref => refAs<AwsWafv2WebAcl>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `resource_arn` attribute.
  TfRef<String> get resourceArn =>
      TfRef.attribute<String>(this, 'resource_arn');

  /// Reference to `scope` attribute.
  TfRef<String> get scope => TfRef.attribute<String>(this, 'scope');
}
