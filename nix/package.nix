{ fetchFromGitHub, installShellFiles, lib, pkg-config, rustPlatform, zstd }:
rustPlatform.buildRustPackage {
  pname = "seeds";
  version = "0.1.0-3fdb291d";

  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "seeds";
    rev = "3fdb291d4f21c25b34fa6c0967a9d45ec8ae52a7";
    hash = "sha256-dQVhSK70z9ovCerTgFYIwgpR0xvdJJrbUeFkXqcF3m0=";
  };

  cargoLock = {
    lockFile = ../Cargo.lock;
    outputHashes = {
      "rhizome-0.1.0" = "sha256-wQHFdILVUoFQxdPEGmbENCddlq0CMZJ1tJAcMNv+zpQ=";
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
