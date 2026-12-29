{ fetchFromGitHub, lib, rustPlatform, installShellFiles, pkg-config, zstd }:

rustPlatform.buildRustPackage {
  pname = "espalier";
  version = "0.1.0-70186a0e";
  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "espalier";
    rev = "70186a0e361af2c857beaa6c5a792500e84810ab";
    hash = "sha256-cVqSNRROs53JJFRb4xkv9aSTeGgFk6z2kxoeDry85UU=";
  };
  cargoLock = {
    lockFile = ../Cargo.lock;
    outputHashes = {
      "rhizome-0.1.0" = "sha256-kzYau2Y21LX2NAgb5oBKaPcPdyec9Zj6Htb6OpUW050=";
    };
  };
  nativeBuildInputs = [ installShellFiles pkg-config ];
  buildInputs = [ zstd ];
  postInstall = ''
    "$out/bin/espalier" completions bash > espalier.bash
    "$out/bin/espalier" completions zsh > _espalier
    "$out/bin/espalier" completions fish > espalier.fish
    installShellCompletion --cmd espalier \
      --bash espalier.bash \
      --zsh _espalier \
      --fish espalier.fish
  '';
  doCheck = false;
  meta = with lib; {
    description = "Standalone Git native specs and plans CLI";
    homepage = "https://github.com/RogerNavelsaker/espalier";
    license = licenses.mit;
    mainProgram = "espalier";
    platforms = platforms.linux ++ platforms.darwin;
  };
}
