set positional-arguments
set shell := ["bash", "-euo", "pipefail", "-c"]

default:
    @just --justfile workflow.just --list

# Run a recipe from the project's Justfile in its development shell.
task recipe *args:
    @case "$1" in test-wasm) shell=wasm-test ;; fuzz|fixtures) shell="$1" ;; *) shell=default ;; esac; \
      exec nix develop ".#$shell" --command just --justfile Justfile -- "$@"

check: (task "check")

test: (task "test")

lint: (task "lint")

ci: (task "ci")

test-wasm: (task "test-wasm")
