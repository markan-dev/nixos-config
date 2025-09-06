#!/usr/bin/env bash

host_name="$1"
partition_name="$2"

if [ "$host_name" ] && [ "$partition_name" ]; then
    local flake
    flake="git+https://codeberg.org/supersas/nixos-config#$host_name"

    nix shell nixpkgs#disko
    sudo disko --mode disko --option experimental-features "flakes pipe-operators" --flake "$flake" --disk main "$partition_name"
    sudo nixos-install --experimental-features "flakes pipe-operators" --no-channel-copy --no-root-password --flake "$flake"
else
    echo "Usage: ./install.sh <host_name> <partition_name>"
fi
