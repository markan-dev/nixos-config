#!/usr/bin/env bash

set -euo pipefail

if [ ! -v 1 ] || [ ! -v 2 ]; then
	echo "Usage: ./install.sh <host_name> <partition>"
	exit 1
fi

host_name="$1"
partition="$2"

sudo mount -o remount,size=20G,noatime /nix/.rw-store
sudo nix --experimental-features 'nix-command flakes' \
	run 'github:nix-community/disko/latest#disko-install' \
	-- --option extra-experimental-features 'flakes pipe-operators' \
	--flake "git+https://codeberg.org/markan/nixos-config#$host_name" \
	--disk main "$partition"
