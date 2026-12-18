# Changelog

All notable changes to Assay's public surface are recorded here. The public
surface is the CLI commands, flags and usage text, the HTTP routes and their
`openapi.yaml` schemas, and the report shapes consumers parse. Internal-only
changes and documentation edits do not need an entry.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).
Add entries under `[Unreleased]`, and see
[CONTRIBUTING.md](CONTRIBUTING.md#changelog) for the CI check and the
`skip-changelog` opt-out label.

## [Unreleased]

### Added

- `assay doctor` resolves the effective network, Horizon, Soroban RPC and
  StellarExpert settings from flags and environment, probes each endpoint with
  a short timeout, compares network passphrases, and prints one line per check
  with a fix hint. It exits non-zero when a check fails.
- `make doctor` reports the Go version `go.mod` expects and checks the local
  toolchain against it.
- A scheduled monitor opens or updates one tracking issue when a required
  workflow shows `startup_failure` on recent pull request runs.
- A CI check requires a `CHANGELOG.md` entry when `cmd/assay/main.go`,
  `openapi.yaml`, `internal/mechanics/mechanics.go` or `internal/api/api.go`
  changes. The documented `skip-changelog` label opts out.

### Changed

- `go.mod` is the single source of the Go patch version: CI derives its
  attest-reproducibility matrix with `scripts/go-version.sh`, and a test fails
  when another file repeats the patch version.
