{ fetchFromGitHub, installShellFiles, lib, pkg-config, rustPlatform, zstd }:
rustPlatform.buildRustPackage {
  pname = "seeds";
  version = "0.1.0-50204111";

  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "seeds";
    rev = "50204111942448e217e7d062cd475ae66560d72e";
    hash = "sha256-kABkB42vmRoasskoACyKOrHMexjxLsYP2uNGFGMklKg=";
  };

  cargoLock = {
    lockFile = ../Cargo.lock;
    outputHashes = {
      "rhizome-0.1.0" = "sha256-Cv6e01hy2xXwmja+JpKKeTEuHseG6DnguTrIMGAKiyI=";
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
