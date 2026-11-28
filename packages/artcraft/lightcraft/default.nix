{ pkgs }:

let 
  pname = "lightcraft";
  version = "0.21.1";
  arch = "x86_64";
  hash = "sha256-xCEtoid3oAANnrZshbeGXp6ZEfR6YCB9eFK3wGOtqKk=";

  src = pkgs.fetchurl {
    inherit hash;
    url = "https://github.com/storytold/lightcraft/releases/download/v${version}/lightcraft-${version}-linux-${arch}.AppImage";
  };

  originalContents = pkgs.appimageTools.extract {
    inherit pname version src;
  }; # apparently this should mean fuzzel and stuff pick it up!

in
pkgs.appimageTools.wrapType2 {
  inherit pname version src;

  extraInstallCommands = ''
    install -Dm644 \
      ${originalContents}/usr/share/applications/ai.storyteller.lightcraft.desktop \
      $out/share/applications/ai.storyteller.lightcraft.desktop

      cp -r ${originalContents}/usr/share/icons $out/share/

      sed -i 's|^Exec=|Exec=env WGPU_BACKEND=gl |' $out/share/applications/ai.storyteller.lightcraft.desktop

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