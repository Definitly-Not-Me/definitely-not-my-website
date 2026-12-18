{
  pkgs ? import <nixpkgs> { },
}:

pkgs.mkShell {
  name = "Mint Development";
  packages = with pkgs; [
    asdf-vm
    mint
    caddy
  ];

  shellHook = ''
    #  Initialize asdf shims and shell functions
    # Not needed since mint is in nixpkgs but in case we need to manually update
    # export PATH="''${ASDF_DATA_DIR:-$HOME/.asdf}/shims:$PATH"
    # if [ -d "''${ASDF_DATA_DIR:-$HOME/.asdf}/plugins" ]; then
    #   find "''${ASDF_DATA_DIR:-$HOME/.asdf}/plugins" -type f -path "*/bin/*" -exec sed -i 's|#!/bin/bash|#!/usr/bin/env bash|g' {} + 2>/dev/null || true
    # fi

    echo "--------------------------------------------"
    echo " $(mint version) is ready!"
  '';
}
