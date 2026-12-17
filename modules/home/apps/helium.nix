# ░▒▓ HELIUM ▓▒░ ───────────────────────────────────────────────
# scope    USER
# concern  helium 
# owns     helium
# debug    which helium
# ──────────────────────────────────────────────────────────────


{ pkgs, ... }:

let
  version = "0.23.3.1";
  src = pkgs.fetchurl {
    url = "https://github.com/imputnet/helium-linux/releases/download/${version}/helium-${version}-x86_64.AppImage";
    hash = "sha256-2Xxfcx017x7F1S7w1cErx8FFkMgvWcKZdZG8EKZOt7Q=";
  };

  helium = pkgs.appimageTools.wrapType2 {
    pname = "helium";
    inherit version src;

    extraInstallCommands = let
      appimageContents = pkgs.appimageTools.extract {
        pname = "helium";
        inherit version src;
      };
    in ''
      install -m 444 -D ${appimageContents}/helium.desktop $out/share/applications/helium.desktop
      substituteInPlace $out/share/applications/helium.desktop \
        --replace-warn 'Exec=AppRun' 'Exec=helium'
      cp -r ${appimageContents}/usr/share/icons $out/share/ 2>/dev/null || true
    '';
  };
in
{
  home.packages = [ helium ];
}
