{ fetchFromGitHub, lib, rustPlatform, installShellFiles, pkg-config, zstd }:

rustPlatform.buildRustPackage {
  pname = "espalier";
  version = "0.1.0-d88f4dad";
  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "espalier";
    rev = "d88f4dad165c2991efdb15307fc6632372a9a020";
    hash = "sha256-X+GeiLN9izboyuJ0BBBYCxSaFCKzKpeL1APffUBn2hw=";
  };
  cargoLock = {
    lockFile = ../Cargo.lock;
    outputHashes = {
      "rhizome-0.1.0" = "sha256-wQHFdILVUoFQxdPEGmbENCddlq0CMZJ1tJAcMNv+zpQ=";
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
