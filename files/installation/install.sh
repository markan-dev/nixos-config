#!/usr/bin/env bash

host_name="$1"
partition_name="$2"

if [ "$host_name" ] && [ "$partition_name" ]; then
    sudo mount -o remount,size=20G,noatime /nix/.rw-store

    sudo nix --experimental-features 'nix-command flakes' run 'github:nix-community/disko/latest#disko-install' -- --option experimental-features 'flakes pipe-operators' --flake "git+https://codeberg.org/supersas/nixos-config#$host_name" --disk main $partition_name
else
    echo "Usage: ./install.sh <host_name> <partition_name>"
fi
