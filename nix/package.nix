{ fetchFromGitHub, lib, rustPlatform, installShellFiles, pkg-config, zstd, git, bash, coreutils }:

rustPlatform.buildRustPackage {
  pname = "espalier";
  version = "0.1.0-20cadf2";
  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "espalier";
    rev = "20cadf2c8681730fd30885a068859770ef82cad0";
    hash = "sha256-3jpIKI9tvEM9YkwTRqtHtf2MXH9BB8dd+3kP1xsH9tU=";
  };
  cargoHash = "sha256-PpXSrSSjp23Uutgnlhco65zRSPd1T28Zabes/YKntFs=";
  nativeBuildInputs = [ installShellFiles pkg-config ];
  nativeCheckInputs = [ git bash coreutils ];
  preCheck = ''
    export TEST_SH="${bash}/bin/sh"
    export TEST_ENV="${coreutils}/bin/env"
    export TEST_FALSE="${coreutils}/bin/false"
    export TEST_TRUE="${coreutils}/bin/true"
    export TEST_GIT="${git}/bin/git"
  '';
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
  meta = with lib; {
    description = "Standalone Git native specs and plans CLI";
    homepage = "https://github.com/RogerNavelsaker/espalier";
    license = licenses.mit;
    mainProgram = "espalier";
    platforms = platforms.linux ++ platforms.darwin;
  };
}
