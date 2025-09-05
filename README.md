# Nixos-config

## Overview

Nixos-config is a nix flake with system configurations organized with custom modules.

### Structure

### Installation

Download Nix OS minimal ISO.

Then boot it and run:

```bash
sudo mount -o remount,size=20G,noatime /nix/.rw-store
sudo nix --experimental-features 'nix-command flakes' run 'github:nix-community/disko/latest#disko-install' -- --option experimental-features 'flakes pipe-operators' --flake 'git+https://codeberg.org/supersas/nixos-config' --disk main <partition_name>
```

## License

This project is licensed under the `MIT` License. See the [LICENSE](LICENSE) file for details.
