# Espalier Phase 1 packaging contract

Global contract: Home PR #27 at `e7e96af220b406279a1c0c968d5a28e836cbb476`, global spec `suite-phase1`, plan `suite-phase1-rollout`, epic `main-96eb41`. Source planning handoff: RogerNavelsaker/espalier PR #17 at `2064d00e234e0573f12b9bdfbcff740bc15cfbe0`; this draft revision is not the eventual verified source revision.

This package lane owns source packaging for Espalier global item #3. Cross-repo coordinator `main-f3c9e1` covers source/package verification; subsequent installation and compatibility checks belong to `main-ce6e98`. Packaging closure is reported to `main-f33057`. These are references only and are not local Seeds edges.

Local owner: `suite-phase1-rollout-f4b9a1` (nonblocking scope record). Actionable task: `suite-phase1-rollout-069fce`.

## Entry gates

Execution starts only after this lane's verified Espalier source revision exists and `main-55b710` records the real merged 40-hex Rhizome SHA. The source planning draft or any candidate revision is not final source evidence.

## Package paths and evidence

- `nix/package.nix`: set the verified Espalier source revision and source hash; remove `doCheck = false` to restore default checks. Update `cargoHash` or `outputHashes` when required by source/dependency changes. Apply project-specific dependency feature changes only when required by the global spec.
- `Cargo.lock`: update as applicable and verify the Rhizome git source revision matches the exact merged SHA from `main-55b710`.
- Record exact source and package revisions, shared Rhizome pin, hashes and lockfile changes.
- Run and record the reproducible per-package sandbox command `nix build .#packages.x86_64-linux.default` (or the matching platform output), including result evidence that `preCheck` and `cargo test` pass.
- Record channel propagation after package merge.

Package verification completes at the source/package lane. Coordinator and worker installation/version and receipt compatibility checks remain external gate `main-ce6e98`; production schema-2 writes require that installation and rollout sign-off.
