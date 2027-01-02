# Changelog

## 0.40.1 - 2027-01-02

- No API changes and no provider pin moves (`supabase/supabase` 1.13.0). Requires `terradart_core` 0.40.1, whose synth issues `terradart --json` lists in `error.issues`.

## 0.40.0 - 2026-12-26

- First beta release. No API changes and no provider pin moves (`supabase/supabase` 1.13.0).

## 0.39.0

- Initial catalog for `supabase/supabase`: a factory for every resource and
  data source at the pin recorded by `kSupabaseProviderVersionConstraint`.
- `SupabaseProvider` takes no access token. Apply authenticates through
  `SUPABASE_ACCESS_TOKEN`, and the package synth test fails if a credential
  argument is emitted.
