# ---------------------------------------------------------------------------
# GENERATED FILE — managed by flake-hub (golden-base).
# Do not edit manually: `nix run .#generate` overwrites it.
# To change it, edit repo.nix, or the template in the pack that owns it.
# ---------------------------------------------------------------------------

# Re-render the golden files from repo.nix into the working tree.
[group('golden')]
generate:
    nix run .#generate

# Regenerate, then fail if anything moved. This is the drift check CI runs.
[group('golden')]
drift: generate
    git diff --exit-code

# Run this repo's flake checks.
[group('golden')]
flake-check:
    nix flake check

# Move every golden-* input to its newest release tag, then regenerate.
[group('golden')]
update-golden: && generate
    #!/usr/bin/env bash
    set -euo pipefail
    sed -n 's|^ *\(golden-[a-z-]*\)\.url = "github:\([^?]*\)?dir=[^&]*&ref=refs/tags/golden-[a-z-]*-\([0-9.]*\)";|\1 \2 \3|p' flake.nix |
    while read -r input repo current; do
      latest=$(git ls-remote --tags --refs "https://github.com/$repo" "$input-*" \
        | sed "s|.*refs/tags/$input-||" | grep -E '^[0-9]+\.[0-9]+\.[0-9]+$' \
        | sort -t. -k1,1n -k2,2n -k3,3n | tail -1)
      [ -n "$latest" ] && [ "$latest" != "$current" ] || continue
      echo "$input: $current -> $latest"
      sed -i.bak "s|refs/tags/$input-$current\"|refs/tags/$input-$latest\"|" flake.nix
      rm flake.nix.bak
    done
    nix flake lock
