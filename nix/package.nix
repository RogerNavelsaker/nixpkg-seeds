{ fetchFromGitHub, installShellFiles, lib, pkg-config, rustPlatform, zstd }:
rustPlatform.buildRustPackage {
  pname = "seeds";
  version = "0.1.0-08f8e8ae";

  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "seeds";
    rev = "08f8e8aeda13e03e31952d0cc456f09d0b20d943";
    hash = "sha256-vVCOmnHDQzwP8lhLMjWHeyFMr463StxwFyGZ1JI8Fpk=";
  };

  cargoLock = {
    lockFile = ../Cargo.lock;
    outputHashes = {
      "rhizome-0.1.0" = "sha256-JAcQPrMbQnxtHdPHMZTfaAinzIy+HXbPMYAPPqvLBhg=";
    };
  };

  nativeBuildInputs = [ installShellFiles pkg-config ];
  buildInputs = [ zstd ];
  doCheck = false;

  postInstall = ''
    "$out/bin/seeds" completions bash > seeds.bash
    "$out/bin/seeds" completions zsh > _seeds
    "$out/bin/seeds" completions fish > seeds.fish
    installShellCompletion --cmd seeds --bash seeds.bash --zsh _seeds --fish seeds.fish
  '';

  meta = with lib; {
    description = "Git-native issue tracker with Turso index over JSONL";
    homepage = "https://github.com/RogerNavelsaker/seeds";
    license = licenses.mit;
    mainProgram = "seeds";
    platforms = platforms.linux ++ platforms.darwin;
  };
}
