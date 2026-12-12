{ pkgs }:

let 
  pname = "pdfcraft";
  version = "0.23.2";
  arch = "x86_64";
  hash = "sha256-jZL9p9L20MYct1PwJUVBl6X0ttD+kPps6If9Kgp6VFk=";

  src = pkgs.fetchurl {
    inherit hash;
    url = "https://github.com/storytold/pdfcraft/releases/download/v${version}/pdfcraft-${version}-linux-${arch}.AppImage";
  };

  originalContents = pkgs.appimageTools.extract {
    inherit pname version src;
  }; # apparently this should mean fuzzel and stuff pick it up!

in
pkgs.appimageTools.wrapType2 {
  inherit pname version src;

  extraInstallCommands = ''
    install -Dm644 \
      ${originalContents}/usr/share/applications/ai.storyteller.pdfcraft.desktop \
      $out/share/applications/ai.storyteller.pdfcraft.desktop

    cp -r ${originalContents}/usr/share/icons $out/share/

  '';

  extraPkgs = pkgs: with pkgs; [
    vulkan-loader
    libxkbcommon
    wayland
    libglvnd
    dbus
    dbus.lib
  ];
}