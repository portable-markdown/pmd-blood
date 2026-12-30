# Workspace tasks. `just --list` describes each recipe; `just check` runs every
# check: the types, the lint rules, the tests, the constants that hold files,
# the program and the WebAssembly module, all with the toolchain that
# workspace.blood pins.

[private]
default:
    @just --list

# Typecheck every package
types:
    blood check

# Run the lint rules on every package
lint:
    blood lint

# Run every test in the workspace
test:
    blood test

# Write the constants that hold files (tools/embed.sh)
embed:
    tools/embed.sh

# Check that writing the constants again changes nothing
embed-check: embed
    git diff --exit-code --stat -- pkg

# Build the pmd command, build/pmd
build:
    blood build pkg/cli/main.blood -o build/pmd

# Build pkg/web as a WebAssembly module, build/pmd_web.wasm
wasm:
    blood build pkg/web --emit cdylib --target wasm32-unknown-unknown --opt z -o build/pmd_web.wasm

# Run types, lint, test, embed-check, build and wasm, stopping at the first failure
check: types lint test embed-check build wasm

# Compare the pmd command with the one of pmd-rs at `theirs`, on files (tools/compare.blood)
compare theirs +files: build
    blood run tools/compare.blood -- build/pmd {{theirs}} {{files}}
