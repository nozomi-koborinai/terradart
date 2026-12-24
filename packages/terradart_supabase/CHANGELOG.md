# Changelog

## 0.39.0

- Initial catalog for `supabase/supabase`: a factory for every resource and
  data source at the pin recorded by `kSupabaseProviderVersionConstraint`.
- `SupabaseProvider` takes no access token. Apply authenticates through
  `SUPABASE_ACCESS_TOKEN`, and the package synth test fails if a credential
  argument is emitted.
