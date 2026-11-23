# The native libraries of the Linux build (the GitHub workflow installed them with apt): GTK 4, libadwaita, Pango, Cairo, GLib and the protobuf compiler for cterm-proto's build script.
# Repository-owned (not a ccid-rendered check-shell): the checks in .ci/ccid.toml enter it explicitly. Same nixpkgs pin as ccid's check-shell, so the compiler libraries match the fleet.
{ pkgs ? import (builtins.fetchTarball {
  url = "https://github.com/NixOS/nixpkgs/archive/b7c2ada94fe99c15b0dbcf4d11fd7850b957a436.tar.gz";
  sha256 = "sha256-IItrdb7Puk05RqOBWZYFC5X6Wl1sJmCfh5MWVHw5iMM=";
}) {} }:
pkgs.mkShell {
  nativeBuildInputs = [ pkgs.pkg-config pkgs.protobuf ];
  buildInputs = [ pkgs.gtk4 pkgs.libadwaita pkgs.pango pkgs.cairo pkgs.glib pkgs.gdk-pixbuf pkgs.graphene ];
  # the test binaries of cterm-gtk load these at run time (cargo test runs them straight from target/)
  shellHook = ''
    export LD_LIBRARY_PATH=${pkgs.lib.makeLibraryPath [ pkgs.gtk4 pkgs.libadwaita pkgs.pango pkgs.cairo pkgs.glib pkgs.gdk-pixbuf pkgs.graphene ]}''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}
  '';
}
