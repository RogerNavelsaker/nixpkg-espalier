{ fetchFromGitHub, lib, rustPlatform, installShellFiles, pkg-config, zstd, git, bash, coreutils }:

rustPlatform.buildRustPackage {
  pname = "espalier";
  version = "0.1.0-d13d83c";
  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "espalier";
    rev = "d13d83c250dd7337cd3df46a090fdb27f82033f0";
    hash = "sha256-hM+0juMnM0FztuZmU1IwNI/mUF09Wrz3zUg+6JcaaZc=";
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
