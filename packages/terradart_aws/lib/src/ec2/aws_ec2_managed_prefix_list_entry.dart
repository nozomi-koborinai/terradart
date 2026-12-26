// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_ec2_managed_prefix_list.dart' show AwsEc2ManagedPrefixList;

/// Sensitive field paths for `aws_ec2_managed_prefix_list_entry`.
const Set<String> _awsEc2ManagedPrefixListEntrySensitive = <String>{};

/// Factory wrapper for `aws_ec2_managed_prefix_list_entry`.
final class AwsEc2ManagedPrefixListEntry extends Resource {
  AwsEc2ManagedPrefixListEntry(
    super.localName, {
    required TfArg<String> cidr,
    TfArg<String>? description,
    required RefTo<AwsEc2ManagedPrefixList> prefixListId,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'cidr': cidr,
           'description': ?description,
           'prefix_list_id': prefixListId.encodeAs('id'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_ec2_managed_prefix_list_entry';

  @override
  Set<String> get sensitiveFields => _awsEc2ManagedPrefixListEntrySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsEc2ManagedPrefixListEntry>`.
  RefTo<AwsEc2ManagedPrefixListEntry> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `cidr` attribute.
  TfRef<String> get cidr => TfRef.attribute<String>(this, 'cidr');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `prefix_list_id` attribute.
  TfRef<String> get prefixListId =>
      TfRef.attribute<String>(this, 'prefix_list_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
