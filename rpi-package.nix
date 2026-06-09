{
  pkgs ? import <nixpkgs> { },
}:
let
  inherit (pkgs) lib;
  pkgs' = pkgs.pkgsCross.raspberryPi.pkgsStatic;
in
pkgs'.rustPlatform.buildRustPackage ({
  pname = "grocy";
  version = (lib.importTOML ./Cargo.toml).package.version;

  nativeBuildInputs = [ ];

  buildInputs = [ ];

  src = lib.fileset.toSource {
    root = ./.;
    fileset = lib.fileset.unions [
      ./src
      ./Cargo.toml
      ./Cargo.lock
    ];
  };
  cargoLock.lockFile = ./Cargo.lock;
})
