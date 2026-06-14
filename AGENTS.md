# AGENTS.md

## Project Shape
- This flake packages the pure-Python Modal CLI (`modal`) from its upstream PyPI wheel (`py3-none-any`).
- `flake.nix` wires `forAllSystems` over `nixos-unstable` and `callPackage`s the derivation in `nix/package.nix`; it exposes both `packages.${system}.modal` and `packages.${system}.default`.
- `nix/package.nix` builds with `python3.pkgs.buildPythonApplication` using `format = "wheel"`; runtime deps come from `python3.pkgs`, with the exception of `synchronicity`, which is not in nixpkgs and is built locally from its own pure-Python wheel as a `let` binding.
- The supported systems are `x86_64-linux`, `aarch64-linux`, `aarch64-darwin`, and `x86_64-darwin`; the wheel is universal.

## Toolchain
- Rolling `github:NixOS/nixpkgs/nixos-unstable`; do not pin a commit.
- No `flake-utils` — the inline `forAllSystems = nixpkgs.lib.genAttrs systems;` pattern is used instead.
- Formatter is `nixpkgs-fmt`; 2-space indentation, functional Nix style.

## Commands
- Build the package: `nix build .#modal`
- Run the CLI via nix: `nix run .#modal -- --help`
- Print the version: `nix run .#modal -- --version` (expect `modal client version: 1.5.0`)
- Format Nix files: `nix fmt`
- Check the flake: `nix flake check --print-build-logs`

## Packaging
- The `modal` and `synchronicity` wheels are fetched directly via `fetchurl` with SRI `hash` values; `doCheck = false` and `dontUseSetuptoolsCheck = true` since there is nothing to compile or test.
- The `console_scripts` entry point `modal` is declared in the wheel's `entry_points.txt` and wired up automatically by `buildPythonApplication` — no wrapper is needed.
- If a dependency version constraint changes upstream, re-check the `requires_dist` of the `modal` PyPI release and update `propagatedBuildInputs` accordingly.

## Versioning
- `version = "1.5.0";` is a `let`-binding at the top of `nix/package.nix`; bump it (and the wheel `url`/`hash`) when releasing a new upstream version.
- `synchronicity` carries its own local `version = "0.12.3";` and must satisfy modal's `synchronicity ~=0.12.3` constraint.
