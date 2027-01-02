# nixpkg-seeds

Nix packaging for [Seeds](https://github.com/RogerNavelsaker/seeds), a git-native issue tracker.

## Package

- Upstream commit: `e9497a33a20fe74410f494ecdc3dbd61107ad635`
- Installed binary: `seeds`
- Build: `rustPlatform.buildRustPackage` with the upstream `Cargo.lock` and a pinned `rhizome` git dependency
- Shell completions: bash, zsh, and fish

## Files

- `flake.nix`: flake entrypoint and development shell
- `nix/package.nix`: Rust package derivation
- `Cargo.lock`: dependency lockfile from the pinned upstream commit
