# Nixos-config

## Overview

Nixos-config is a nix flake with system configuration organized with modules.

### Structure

### Installation

1. Download Nix OS [minimal ISO](https://nixos.org/download).

2. Boot it and run:

```bash
sh -c 'bash <(curl -s https://codeberg.org/supersas/nixos-config/raw/branch/main/files/installation/install.sh) <hostname> <partition_name>'
```

> **Note** Replace `<hostname>` `<partition_name>` with your preffered values, you can list partitions with `lsblk`.

4. Reboot after installation:

```bash
reboot
```

5. Log in:

- **Username**: `maro`
- **Password**: `maro`

6. Open a **terminal** - `SUPER + 3` and set your password:

```bash
passwd $USER
```

7. Open **Element Desktop** - `SUPER + 4`, log in, then go to: **Settings** > **Apperance** > **Theme** and set it to `custom-theme`

8. Optionally generate a SSH key:

```bash
ssh-keygen -t ed25519 -a 100
```

## License

This project is licensed under the `MIT` License. See the [LICENSE](LICENSE) file for details.
