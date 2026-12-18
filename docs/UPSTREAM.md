# Sync with Rectangle

`origin` is [Aurbey/NoiseOFF.tangle](https://github.com/Aurbey/NoiseOFF.tangle). `upstream` is [rxhanson/Rectangle](https://github.com/rxhanson/Rectangle).

- `main` mirrors upstream commits only.
- `tangle` is the product branch.
- Use `feature/*` for product changes and `integration/*` for upstream updates.

1. Run `./scripts/check-upstream.sh`. It reports the latest stable release and upstream changes. It fetches Git metadata but does not check out files, merge or push.
2. With a clean checkout, run `git fetch upstream main --tags`, `git switch main`, and `git merge --ff-only upstream/main`. Stop if it is not a fast-forward. After verifying the result, push only to `origin main`.
3. Create an integration branch from `tangle` and merge an explicit upstream tag or commit there, not directly into the product branch. Use `git merge --no-ff --no-commit <ref>` to inspect the proposed merge before committing.
4. Review conflicts, dependencies, app identity, signing, preference isolation and update behavior. Build and test the integration branch, record the upstream ref and results, then merge into `tangle` after review. Do not force-push or merge automatically.

The original MIT license and copyright notices stay with the fork.
