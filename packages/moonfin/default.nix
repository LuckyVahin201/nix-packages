{ pkgs }:

let 
  pname = "moonfin"; # for some reason wrapType2 expects this not name? stupid thing.
  version = "3.1.1";
  hash = "sha256-B8yr0eDmJuizzjKuqwZ92cE0aFWwQB4HynMs6pM08tc=";

  src = pkgs.fetchurl {
    url = "https://github.com/Moonfin-Client/Moonfin-Core/releases/download/${version}/Moonfin_Linux_v${version}.AppImage";
    hash = hash;
  };

  originalContents = pkgs.appimageTools.extract {
    inherit pname version src;
  }; # apparently this should mean fuzzel and stuff pick it up!

in
pkgs.appimageTools.wrapType2 {
  inherit pname version src;

  extraPkgs = pkgs: [
    pkgs.libepoxy
    pkgs.libxv
  ];

  extraInstallCommands = ''
    install -Dm644 ${originalContents}/org.moonfin.linux.desktop \
      $out/share/applications/org.moonfin.linux.desktop

    cp -r ${originalContents}/usr/share/icons $out/share/
  ''; # 
}