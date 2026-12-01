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
