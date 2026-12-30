{ fetchFromGitHub, lib, rustPlatform, installShellFiles, pkg-config, zstd }:

rustPlatform.buildRustPackage {
  pname = "espalier";
  version = "0.1.0-0f9d0ccd";
  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "espalier";
    rev = "0f9d0ccd2836cf18268a47bd953dadd90c2c595d";
    hash = "sha256-DtcoGg4EjlXSYzUgUYByAEUFjJ7kVVpncgrIruaSPLc=";
  };
  cargoLock = {
    lockFile = ../Cargo.lock;
    outputHashes = {
      "rhizome-0.1.0" = "sha256-iX8CoDtyl94+D9LRquoqvUvVm8HzI/0nXltDaSJVNyo=";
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
