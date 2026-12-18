#!/bin/sh
# Read-only with respect to the checkout and local branches. Fetch updates Git metadata only.
set -eu
root=$(git -C "$(dirname "$0")" rev-parse --show-toplevel)
cd "$root"
case "$(git remote get-url upstream)" in
  https://github.com/rxhanson/Rectangle.git|git@github.com:rxhanson/Rectangle.git) ;;
  *) printf '%s\n' 'upstream is not the expected Rectangle repository.' >&2; exit 1 ;;
esac
for ref in refs/heads/upstream-sync refs/heads/main; do
  git rev-parse --verify "$ref" >/dev/null
done

printf '\n%s\n' 'Latest stable GitHub release:'
if command -v gh >/dev/null 2>&1 &&
   gh api repos/rxhanson/Rectangle/releases/latest --jq '[.tag_name, .html_url] | @tsv'; then
  :
else
  printf '%s\n' 'Not verified by gh; see https://github.com/rxhanson/Rectangle/releases/latest' >&2
fi

git -c fetch.prune=false -c fetch.pruneTags=false fetch --no-tags --no-recurse-submodules --refmap= upstream refs/heads/main
tip=$(git rev-parse --verify 'FETCH_HEAD^{commit}')
mirror=refs/heads/upstream-sync
product=refs/heads/main
printf '\nUpstream main: %s\n' "$tip"
printf '%s\n' 'Mirror / upstream-only commit counts (left / right):'
git rev-list --left-right --count "$mirror...$tip"
if ! git merge-base --is-ancestor "$mirror" "$tip"; then
  printf '%s\n' 'upstream-sync is not a fast-forward candidate. Investigate; do not reset or force-push.' >&2
fi
printf '\n%s\n' 'Upstream commits not in product main (latest 30):'
git --no-pager log --oneline -n 30 "$product..$tip"
base=$(git merge-base "$product" "$tip")
printf '\n%s\n' 'Upstream changes since the common ancestor:'
git --no-pager diff --stat "$base" "$tip"
printf '\n%s\n' 'No checkout, merge, or push performed.'
