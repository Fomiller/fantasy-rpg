# ---------------------------------------------------------------------------
# GENERATED FILE — managed by flake-hub (golden-infra).
# Do not edit manually: `nix run .#generate` overwrites it.
# To change it, edit repo.nix, or the template in the pack that owns it.
# ---------------------------------------------------------------------------

# Fomiller/gh-actions calls these as `just infraDir=<dir> plan-all`, so the
# names and the variable are fixed. Point at another env the same way:
#   just infraDir=infra/live/prod plan-all
infraDir := "infra/live/dev"

# Plan every stack in one env.
[group('infra')]
plan-all:
    doppler run --name-transformer tf-var -- \
    terragrunt stack run --tf-path terraform --working-dir {{infraDir}} plan

# Apply every stack in one env. Does not prompt, so CI can run it.
[group('infra')]
apply-all:
    doppler run --name-transformer tf-var -- \
    terragrunt --non-interactive stack run --tf-path terraform --working-dir {{infraDir}} apply
