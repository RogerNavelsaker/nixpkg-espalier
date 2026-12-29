{ fetchFromGitHub, lib, rustPlatform, installShellFiles, pkg-config, zstd }:

rustPlatform.buildRustPackage {
  pname = "espalier";
  version = "0.1.0";
  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "espalier";
    rev = "b88895aa805a321308e5f879e6616aaee6fc0aca";
    hash = "sha256-6TCZVcE/l3ULlvVIxV2j6Wt8mdFsDLWZqFQfZqpZ+yE=";
  };
  cargoLock = {
    lockFile = ../Cargo.lock;
    outputHashes = {
      "rhizome-0.1.0" = "sha256-gNTuoKKe6aTv1LgkJCQzFjXNmBkoEESZ/haTCPnm4h8=";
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
