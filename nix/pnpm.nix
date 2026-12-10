{
  lib,
  stdenvNoCC,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:
let
  releases = {
    x86_64-linux = {
      platform = "linux-x64";
      hash = "sha256-H/TbeeCz0CkYnnwa6OI+feHqATbxgOfof8uyg68eDuQ=";
    };
    aarch64-linux = {
      platform = "linux-arm64";
      hash = "sha256-uh9ay4S5MeOPxScSUfjgZkCB4vospN423WQGPhVdRJE=";
    };
    aarch64-darwin = {
      platform = "darwin-arm64";
      hash = "sha256-Il6hPTCthR+ac+9xr7W5niNRbW7FO6U/F2bTcO8PPhw=";
    };
  };
  release = releases.${stdenvNoCC.hostPlatform.system};
in
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "pnpm";
  version = "12.28.0";

  src = fetchurl {
    url = "https://github.com/pnpm/pnpm/releases/download/v${finalAttrs.version}/pnpm-${release.platform}.tar.gz";
    inherit (release) hash;
  };

  sourceRoot = ".";
  nativeBuildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [ autoPatchelfHook ];
  buildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [ stdenv.cc.cc.lib ];
  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall
    mkdir -p "$out/lib/pnpm" "$out/bin"
    cp -r pnpm dist "$out/lib/pnpm/"
    ln -s "$out/lib/pnpm/pnpm" "$out/bin/pnpm"
    runHook postInstall
  '';

  meta = {
    description = "Fast, disk space efficient package manager";
    homepage = "https://pnpm.io";
    license = lib.licenses.mit;
    mainProgram = "pnpm";
    platforms = builtins.attrNames releases;
  };
})
