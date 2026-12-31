# Espalier Phase 1 rollout packaging plan

Global contract: Home PR #27 at `e7e96af220b406279a1c0c968d5a28e836cbb476`; global spec `suite-phase1`; global plan `suite-phase1-rollout`; epic `main-96eb41`. Source planning handoff: RogerNavelsaker/espalier PR #17 at `2064d00e234e0573f12b9bdfbcff740bc15cfbe0`, distinct from the eventual verified source revision.

This package repo owns the actionable packaging task `suite-phase1-rollout-069fce`, directly linked to local owner `suite-phase1-rollout-f4b9a1`. Cross-repo refs: source/package coordinator `main-f3c9e1`, verified Rhizome pin gate `main-55b710`, packaging closure `main-f33057`, and separate installation/compatibility gate `main-ce6e98`. Foreign IDs are references, not local Seeds edges. The local owner epic is not an execution blocker.

## Steps

1. Wait for this lane's verified Espalier source revision and the real merged Rhizome 40-hex SHA recorded by `main-55b710`.
2. In `nix/package.nix`, update the source revision/hash, remove `doCheck = false`, and update `cargoHash`/`outputHashes` and `Cargo.lock` as applicable. Ensure the lockfile uses the exact shared Rhizome SHA. Change project-specific features only when required by the global spec.
3. Run `nix build .#packages.x86_64-linux.default` in the package sandbox (or matching platform output). Preserve the full command and result showing `preCheck` and `cargo test` pass. Record source/package revisions, shared pin, hash and lockfile changes.
4. After package merge, record channel propagation and report closure evidence to `main-f33057`.
5. Hand off coordinator/worker install and compatibility evidence to external `main-ce6e98` before any production schema-2 writes.
