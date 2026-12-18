# Sync with Rectangle

`origin` is [Aurbey/NoiseOFF.tangle](https://github.com/Aurbey/NoiseOFF.tangle).
`upstream` is [rxhanson/Rectangle](https://github.com/rxhanson/Rectangle).

- `main`: product and default branch.
- `upstream-sync`: exact mirror of upstream's `main`; no fork commits.
- `feature/*` and `fix/*`: product branches from `main`.
- `integration/*`: branches from `main` for reviewing upstream changes.

1. Run `./scripts/check-upstream.sh`. It reports the latest stable release, how far the mirror is from upstream, and the changes not yet in the product. It fetches Git metadata only and never checks out, merges or pushes.
2. With a clean checkout, fetch `upstream`, switch to `upstream-sync` and fast-forward with `git merge --ff-only upstream/main`. Stop if it is not a fast-forward or if the mirror does not exactly match the upstream ref.
3. Before pushing the mirror, confirm that inherited workflows cannot run in the fork. The product workflow's branch filter does not change workflow files on the mirror. If isolation is not verified, leave the mirror local. Do not edit the mirror to change a workflow.
4. Create `integration/rectangle-vX.Y.Z` from `main`. Merge an explicit upstream tag or commit with `git merge --no-ff --no-commit <ref>`; inspect conflicts, dependencies, app identity, signing, preference isolation and update behavior. Build and test before opening a PR into `main`.
5. Do not force-push or push to the upstream repository. Publish only verified refs explicitly. Keep the original MIT license and copyright notices.

The fork's CI tests pushes and PRs targeting `main`. It does not publish releases.
