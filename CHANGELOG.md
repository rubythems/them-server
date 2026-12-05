# Changelog

[![SemVer 2.0.0][📌semver-img]][📌semver] [![Keep-A-Changelog 1.0.0][📗keep-changelog-img]][📗keep-changelog]

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog][📗keep-changelog],
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html),
and [yes][📌major-versions-not-sacred], platform and engine support are part of the [public API][📌semver-breaking].
Please file a bug if you notice a violation of semantic versioning.

[📌semver]: https://semver.org/spec/v2.0.0.html
[📌semver-img]: https://img.shields.io/badge/semver-2.0.0-FFDD67.svg?style=flat
[📌semver-breaking]: https://github.com/semver/semver/issues/716#issuecomment-869336139
[📌major-versions-not-sacred]: https://tom.preston-werner.com/2022/05/23/major-version-numbers-are-not-sacred.html
[📗keep-changelog]: https://keepachangelog.com/en/1.0.0/
[📗keep-changelog-img]: https://img.shields.io/badge/keep--a--changelog-1.0.0-FFDD67.svg?style=flat

## [Unreleased]

### Added

- Added support for JRuby 10.1 and TruffleRuby 34.0.

- kettle-jem-template-20260720-005 - README Support & Community links now
  include RubyForum.
- kettle-jem-template-20260726-001 - Projects now include YARD lint
  configuration and documentation dependencies so documentation issues fail
  before generated docs are refreshed.
- kettle-jem-template-20260727-001 - Spec harness documentation now lists the
  RSpec helpers provided by `kettle-test`.

- kettle-jem-template-20260913-001 - Templating now also surfaces a review
  entry in `dependency_conflicts.resolve` when a direct development
  dependency doesn't support one or more of this project's declared
  `engines:` and has no template-managed modular home (e.g. `sqlite3` on
  `jruby`). Review each entry and pick a resolution per the project's own
  engine support needs.

- kettle-jem-template-20261025-001 - Duel performance regression guards: the
  Perf workflow compares each pull request, each push to main, and, on a
  schedule, the last release, and `rake duel` compares local changes, with
  the benchmarks in `duel/`.

### Changed

- Retemplated project metadata and CI/development automation with `kettle-jem` v7.0.0.

- kettle-jem-template-20260716-002 - Gemspecs now ship fewer repository-only
  files, reducing package noise for downstream packagers.
- kettle-jem-template-20260720-002 - Development Gemfiles now use the released
  `tree_sitter_language_pack` gem 1.13.3 or newer by default.
- kettle-jem-template-20260725-002 - Version specs now use `anonymous_loader` to
  cover `version.rb` without redefining constants, or are removed when version
  specs are not managed for the project.
- kettle-jem-template-20260728-001 - Generated Ruby workflows now use clearer
  setup-ruby-flash planning and can prepare appraisal-only jobs without
  installing the main Gemfile bundle.
- kettle-jem-template-20260801-001 - Generated README gem dashboard links now
  use ClickGems instead of BestGems.

- [kc] kettle-deps-floor: Update dependency floors:
  - anonymous_loader (>= 0.1.3 -> >= 0.1.5)
  - appraisal2 (>= 3.2.0 -> >= 3.2.6)
  - bcrypt (>= 3.1.20 -> >= 3.1.22)
  - dry-types (>= 1.8.3 -> >= 1.9.2)
  - faraday (>= 2.14.0 -> >= 2.15.1)
  - gitmoji-regex (>= 2.0.11 -> >= 2.0.17)
  - hanami-controller (>= 2.2.1 -> >= 2.3.2)
  - kettle-dev (>= 3.0.6 -> >= 3.1.33)
  - kettle-test (>= 2.0.19 -> >= 2.0.30)
  - mail (>= 2.8.1 -> >= 2.9.1)
  - oauth2 (>= 2.0.21 -> >= 2.1.0)
  - rack (>= 3.2.3 -> >= 3.2.9)
  - rack-protection (>= 4.2.1 -> >= 4.2.2)
  - rackup (>= 2.2.1 -> >= 2.3.1)
  - require_bench (>= 1.0.4 -> >= 1.0.5)
  - rodauth (>= 2.41.0 -> >= 2.51.0)
  - rom-sql (>= 3.7.0 -> >= 3.8.0)
  - rspec-pending_for (>= 0.0.17 -> >= 0.1.29)
  - stone_checksums (>= 1.0.8 -> >= 1.0.11)
  - vcr (>= 4 -> >= 6.4.1)
  - version_gem (>= 1.1.15 -> >= 1.1.17)
  - webmock (>= 3 -> >= 3.42.0)

- [kc] kettle-jem/template: updated 84 project files since the last release:
  - code and tests (5)
  - configuration (3)
  - dependencies (36)
  - documentation (3)
  - other (13)
  - workflows (24)

- kettle-jem-template-20261203-002 - Updated `CODE_OF_CONDUCT.md` and README
  badges from Contributor Covenant 2.1 to Contributor Covenant 3.0.
- kettle-jem-template-20261203-004 - Development Gemfiles now pass
  `relative_paths: true` to `nomono` (`>= 1.1.20`) so sibling `Gemfile.lock`
  PATH remotes stay relative and checkout-independent.
- kettle-jem-template-20261203-006 - Trimmed generated `AGENTS.md` to ~4k
  characters by removing duplicate sections, a hardcoded local path, and
  IDE-specific tool names.
- kettle-jem-template-20261203-007 - Split non-Linux CI lanes (macOS and
  Windows) out of `.github/workflows/current.yml` into `.github/workflows/platforms.yml`
  (with `fail-fast: false` and `Jitujoshi71/soft-fail`) so macOS runner starvation does not turn the Current MRI badge red.
- kettle-jem-template-20261204-001 - Documented the `autoload` library-loading
  convention and the `kettle-jem`-managed `version.rb` `require_relative` exception in `AGENTS.md`.
- kettle-jem-template-20261204-002 - Gated the `AGENTS.md` `autoload` loading
  guidance on Ruby `>= 3.2` (and single-threaded CLIs), recommending eager `require_relative` (`require` on `< 1.9.2`) for multi-threaded `< 3.2` or TruffleRuby libraries.

### Deprecated

### Removed

- kettle-jem-template-20261203-005 - Removed retired Tidelift funding links
  and badges; `SECURITY.md` now directs vulnerability reports to GitHub Private
  Vulnerability Reporting.

### Fixed

- Package configured license files in gem release file lists.

- kettle-jem-template-20260720-003 - StructuredMerge Git diff driver config now
  uses the installed `smorg-rb` driver command.
- kettle-jem-template-20260725-001 - Release pull request branches beginning
  with `feature/release` now run JRuby and TruffleRuby workflows.
- kettle-jem-template-20260726-002 - Generated version files now document their
  version namespace and constants, reducing warning-only YARD lint output.
- kettle-jem-template-20260726-003 - Coverage upload steps now treat Coveralls,
  QLTY, and Codecov as optional, so provider outages do not fail CI when local
  coverage thresholds still pass.
- kettle-jem-template-20260728-002 - Generated RuboCop configs now ignore the
  same `gemfiles/vendor/bundle` tree as `.gitignore`, so vendored dependency
  installs are not reported as project lint debt.
- kettle-jem-template-20260728-003 - Generated dep-heads workflows now run
  TruffleRuby jobs with current RubyGems and Bundler, avoiding setup failures
  before the test suite starts.
- kettle-jem-template-20260728-004 - Generated dep-heads workflows now use the
  setup-ruby Bundler install path for direct appraisal Gemfiles, avoiding rv
  lockfile parser failures on Git and path dependencies.
- kettle-jem-template-20260728-005 - VersionGem bootstrap now creates the
  missing canonical version spec when a project only has shim namespace version
  specs.
- kettle-jem-template-20260730-001 - Gemspec package file enumeration now runs
  relative to the gemspec directory, so release package contents stay correct
  even when the gemspec is loaded from another working directory.
- kettle-jem-template-20260801-002 - Generated RSpec helpers now normalize
  managed configuration block bindings structurally, preventing mixed block
  parameter names from producing invalid configuration after a merge.
- kettle-jem-template-20260801-003 - Generated project metadata and
  documentation now normalize configured underscore hostnames to valid
  hyphenated hostnames.
- kettle-jem-template-20260801-004 - Generated organization README logos now
  use GitHub's stable organization avatar endpoint instead of assuming a
  matching Galtzo-hosted asset exists.
- kettle-jem-template-20260802-001 - Devcontainer JSON files now merge as JSONC,
  preserving comments and trailing commas during template updates.

- Restore project database, federation, and rackup development tasks after templating.

- Preserve the Rackup binstub used by the end-to-end test server.

- Preserve tracked project-owned Bundler binstubs during template bootstrap.

### Security

## [0.1.0] - 2026-06-14

- TAG: [v0.1.0][0.1.0t]
- COVERAGE: 72.28% -- 777/1075 lines in 28 files
- BRANCH COVERAGE: 51.76% -- 147/284 branches in 28 files
- 77.50% documented
- Initial release

### Changed

- Raised the runtime dependency floor for `oauth2` to `>= 2.0.21`.
- Updated the locked `auth-sanitizer` runtime dependency to v0.2.1.
- Updated the locked `snaky_hash` runtime dependency to v2.0.5.
- Refreshed generated project templates with `kettle-jem`.
- Retemplated generated project metadata and documentation links for the
  `rubythems` repository organization.

### Fixed

- Restored `docs/CNAME` so the generated documentation site keeps its custom domain.
- Split SQLite adapter dependencies into platform-aware appraisal gemfiles and
  route JRuby SQLite URLs through JDBC so JRuby CI does not install native
  `sqlite3`.
- Kept the MRI-only `debug` gem out of cross-platform appraisal dependency
  resolution so JRuby and TruffleRuby CI do not try to install it.
- Fixed remaining CI failures from E2E database cleanup, gem file fixtures, and
  inherited template coverage thresholds.
- Fixed CI appraisal gemfiles by declaring test dependencies in the gemspec.
- Restored the app-specific Rackup binstub and Rake tasks after the template
  refresh.
- Fixed Hanami route boot by removing the missing `:main` slice mount.
- Fixed Rack boot by loading the actual authentication app.
- Fixed authentication app boot by not starting an undefined Hanami mail
  provider.
- Aligned generated Hanami DB and type namespaces with `Them::Server`.
- Completed the `Them::Server` namespace and require-path migration from the
  legacy upstream naming.
- Configured the Hanami DB provider and legacy DB helper to share Hanami-style
  test database URL handling, including parallel worker suffixes.

[Unreleased]: https://github.com/rubythems/them-server/compare/v0.1.0...HEAD
[0.1.0]: https://github.com/rubythems/them-server/compare/2a13af94f52cddc9142f80fe00f66c800ad2d8eb...v0.1.0
[0.1.0t]: https://github.com/rubythems/them-server/releases/tag/v0.1.0
