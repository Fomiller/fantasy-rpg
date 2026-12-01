# ---------------------------------------------------------------------------
# GENERATED FILE — managed by flake-hub (golden-service).
# Do not edit manually: `nix run .#generate` overwrites it.
# To change it, edit repo.nix, or the template in the pack that owns it.
# ---------------------------------------------------------------------------

# The same commands ci.yml runs for go.

# Build the service.
[group('service')]
build:
    go build -o bin/ ./src/...

# Run the tests.
[group('service')]
test:
    go test ./src/... -race -cover

# Run the linters.
[group('service')]
lint:
    go vet ./src/...
