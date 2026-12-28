# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.2.0] - 2026-12-28

### Added

- Optional RBS type signatures:
  - Core signatures in `sig/` (`LuckyCase`, `InvalidCaseError`, `InvalidConstantError`) without augmenting `String`.
  - Opt-in `String` monkey-patch signatures in `sig-optional/lucky_case/string.rbs`.
  - Automated RBS validation via `spec/rbs_spec.rb` and the `rake rbs` task.
- `InvalidConstantError` raised by `LuckyCase.deconstantize` when passed something other than a named `Module` or `Class`.
- Runnable Ruby `@example` YARD blocks across all public methods in `lib/lucky_case.rb` (46) and `lib/lucky_case/string.rb` (62), with stale `@param` tags corrected.
- Expanded RSpec coverage (207 examples) covering constants, edge cases, Unicode/UTF-8, all 62 `String` monkey-patch methods, and RBS validation.
- Project logo in `doc/_assets/` (`logo.png` and `logo.svg`) embedded in `README.md`.

### Changed

- `LuckyCase.convert_case` (and `String#convert_case` / `String#convert_case!`) now accepts case-insensitive case type names (e.g. `:pascal_case`, `'pascal_case'`, `'PASCAL_CASE'`, `:PASCAL_CASE`).
- `String#set_self_value` now uses `String#replace` instead of `String#gsub!` to avoid backreference hazards on special characters (`\&`, `\'`).

### Fixed

- Fixed `LuckyCase.capital?` and `LuckyCase.capitalized?` (and their `String` counterparts) always returning `false` by checking `FORMATS` in addition to `CASES` in `_case_match?` (and raising `InvalidCaseError` for unknown types).
- Fixed `LuckyCase.decapitalized?` and `LuckyCase.not_capital?` raising `ArgumentError` due to passing `skip_prefixed_underscores` positionally instead of as a keyword argument.
- Fixed `String#mixed_case?` missing the `allow_prefixed_underscores:` keyword argument.
- Fixed `LuckyCase.camel_case('')` raising `NoMethodError` on empty strings (now returns `''`).

[1.2.0]: https://github.com/magynhard/lucky_case/compare/v1.1.0...v1.2.0
