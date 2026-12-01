# ---------------------------------------------------------------------------
# GENERATED FILE — managed by flake-hub (golden-docs).
# Do not edit manually: `nix run .#generate` overwrites it.
# To change it, edit repo.nix, or the template in the pack that owns it.
# ---------------------------------------------------------------------------

# Serve the book with live reload, and open a browser.
[group('docs')]
docs:
    mdbook serve docs --open

# Build the book into docs/book, the same build docs.yml publishes.
[group('docs')]
docs-build:
    mdbook build docs
