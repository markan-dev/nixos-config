# Nixos-config

## Overview

Nixos-config is a nix flake with system configurations organized with custom modules.

### Structure

### Installation

1. Download Nix OS [minimal ISO](https://nixos.org/download).

2. Then boot it and run:

```bash
sh -c 'bash <(curl -s https://codeberg.org/supersas/nixos-config/raw/branch/main/files/installation/install.sh) <hostname> <partition_name>'
```

> **Note** Replace `<hostname>` `<partition_name>` with your preffered values, you can list partitions with `lsblk`.

3. Reboot after installation:

```bash
reboot
```

4. Log in:

- **Username**: `maro`
- **Password**: `maro`

5. Open Teminal with `SUPER + 3`

6. Set your password:

```bash
passwd $USER
```

## License

This project is licensed under the `MIT` License. See the [LICENSE](LICENSE) file for details.
