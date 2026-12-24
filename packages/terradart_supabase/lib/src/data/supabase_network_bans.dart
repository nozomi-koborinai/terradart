// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../project/supabase_project.dart' show SupabaseProject;

/// Sensitive field paths for `supabase_network_bans`.
const Set<String> _supabaseNetworkBansSensitive = <String>{};

/// Factory wrapper for `supabase_network_bans`.
///
/// Reads the IP addresses that Supabase currently blocks from connecting to a
/// project's database. Supabase manages the list, so this data source is
/// read-only. Only IPv4 addresses are reported.
///
/// This is different from [network
/// restrictions](https://supabase.com/docs/guides/platform/network-restrictions),
/// which are an allow list that you set.
final class DataSupabaseNetworkBans extends Data {
  DataSupabaseNetworkBans(
    super.localName, {
    required RefTo<SupabaseProject> projectRef,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'project_ref': projectRef.encodeAs('id')},
       );

  static const String tfType = 'supabase_network_bans';

  @override
  Set<String> get sensitiveFields => _supabaseNetworkBansSensitive;

  /// Reference to `banned_ipv4_addresses` attribute.
  TfRef<List<String>> get bannedIpv4Addresses =>
      TfRef.attribute<List<String>>(this, 'banned_ipv4_addresses');

  /// Reference to `project_ref` attribute.
  TfRef<String> get projectRef => TfRef.attribute<String>(this, 'project_ref');
}
