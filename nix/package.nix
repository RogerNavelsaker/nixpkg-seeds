{ fetchFromGitHub, installShellFiles, lib, pkg-config, rustPlatform, zstd }:
rustPlatform.buildRustPackage {
  pname = "seeds";
  version = "0.1.0-871cf7e1";

  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "seeds";
    rev = "871cf7e1ec9bec42b9c0857ad67484b82ffc580f";
    hash = "sha256-KQT6gjhofC1kEiFyRkajgx5gwaZD7R5cCDwmvZwFupg=";
  };

  cargoLock = {
    lockFile = ../Cargo.lock;
    outputHashes = {
      "rhizome-0.1.0" = "sha256-kzYau2Y21LX2NAgb5oBKaPcPdyec9Zj6Htb6OpUW050=";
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
