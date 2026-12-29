# nixpkg-seeds

Nix packaging for [Seeds](https://github.com/RogerNavelsaker/seeds), a git-native issue tracker.

## Package

- Upstream commit: `5488e4b7aac06cb77b99f3127d82672cfcc2f0e6`
- Installed binary: `seeds`
- Build: `rustPlatform.buildRustPackage` with the upstream `Cargo.lock` and a pinned `rhizome` git dependency
- Shell completions: bash, zsh, and fish

## Files

- `flake.nix`: flake entrypoint and development shell
- `nix/package.nix`: Rust package derivation
- `Cargo.lock`: dependency lockfile from the pinned upstream commit
