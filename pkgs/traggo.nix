{
  lib,
  stdenv,
  fetchurl,
}:

let
  version = "0.8.3";

  sources = {
    x86_64-linux = {
      arch = "amd64";
      hash = "sha256-wUASxdSXXCPoIUdwu6AqEG3n+o/PHRDHoSfr7DBTZjk=";
    };
    aarch64-linux = {
      arch = "arm64";
      hash = "sha256-zETmGpm3dBzIxIIPaVzlLRr0N+gpSOirKDK1Y4iZD3A=";
    };
  };

  source =
    sources.${stdenv.hostPlatform.system}
      or (throw "traggo: unsupported system ${stdenv.hostPlatform.system}");
in
stdenv.mkDerivation {
  pname = "traggo";
  inherit version;

  src = fetchurl {
    url = "https://github.com/traggo/server/releases/download/v${version}/traggo_${version}_linux_${source.arch}.tar.gz";
    inherit (source) hash;
  };

  sourceRoot = ".";
  dontBuild = true;

  installPhase = ''
    install -Dm755 traggo $out/bin/traggo
  '';

  meta = {
    description = "Self-hosted tag-based time tracking";
    homepage = "https://github.com/traggo/server";
    changelog = "https://github.com/traggo/server/releases/tag/v${version}";
    license = lib.licenses.gpl3Only;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = builtins.attrNames sources;
    mainProgram = "traggo";
  };
}
