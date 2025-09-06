#!/usr/bin/env bash

partition_name="$1"

if [ "$partition_name" ]; then
    sudo mount -o remount,size=20G,noatime /nix/.rw-store

    sudo nix --experimental-features 'nix-command flakes' run 'github:nix-community/disko/latest#disko-install' -- --option experimental-features 'flakes pipe-operators' --flake 'git+https://codeberg.org/supersas/nixos-config' --disk main $partition_name
else
    echo "Usage: ./install.sh <partition_name>"
fi
