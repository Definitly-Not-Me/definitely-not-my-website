{
  pkgs ? import <nixpkgs> { },
}:

pkgs.mkShell {
  name = "Mint Development";
  packages = with pkgs; [
    asdf-vm
  ];

  shellHook = ''
    # Initialize asdf shims and shell functions
    export PATH="''${ASDF_DATA_DIR:-$HOME/.asdf}/shims:$PATH"
    if [ -d "''${ASDF_DATA_DIR:-$HOME/.asdf}/plugins" ]; then
      find "''${ASDF_DATA_DIR:-$HOME/.asdf}/plugins" -type f -path "*/bin/*" -exec sed -i 's|#!/bin/bash|#!/usr/bin/env bash|g' {} + 2>/dev/null || true
    fi

    echo "--------------------------------------------"
    echo " $(asdf --version) is ready!"
  '';
}
