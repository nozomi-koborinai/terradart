# Google leftover quickstart

Coverage stack for the `terradart_google` resource factories that no other
example constructs and that are not in `tool/example_debt.yaml`. Dummy
constructor values. Synth only; CI validates the output against the provider.
**Never apply.**

```bash
terradart synth
```

`lib/main.dart` is generated. Regenerate it after a wrap with
`dart tool/coverage_stack.dart --lane google` from the repository root, which
also validates it against the provider; the placeholder values that satisfy
provider validators live in `tool/coverage_dummies/google_leftover.yaml`.

## Before you apply

Dummy constructor values against a Google Cloud project that does not exist. **Never apply.**
