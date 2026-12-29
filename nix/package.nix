{ fetchFromGitHub, installShellFiles, lib, pkg-config, rustPlatform, zstd }:
rustPlatform.buildRustPackage {
  pname = "seeds";
  version = "0.1.0-5488e4b7";

  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "seeds";
    rev = "5488e4b7aac06cb77b99f3127d82672cfcc2f0e6";
    hash = "sha256-FfyFBgwbPOBx2EX+qKFF38tB4TfivWPS6MfMoN9s5BQ=";
  };

  cargoLock = {
    lockFile = ../Cargo.lock;
    outputHashes = {
      "rhizome-0.1.0" = "sha256-gNTuoKKe6aTv1LgkJCQzFjXNmBkoEESZ/haTCPnm4h8=";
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
