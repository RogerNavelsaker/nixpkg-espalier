{ fetchFromGitHub, lib, rustPlatform, installShellFiles, pkg-config, zstd }:

rustPlatform.buildRustPackage {
  pname = "espalier";
  version = "0.1.0-46bf9fe";
  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "espalier";
    rev = "46bf9fef8c2f43f04328066385cdcdedc180766f";
    hash = "sha256-8KJL0F0FhOBJpqcfXOriSGPknaRN3TcSXGsyELPOkXE=";
  };
  cargoHash = "sha256-Yfmbw9iyKHUwruo1aIW3AotXe2t8IkcsjIk9oN2P5hM=";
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
