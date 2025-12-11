# Nixos Config

## Overview

**Nixos Config** is a **Nix flake** with system configuration organized with modules.

![showcase](./example/showcase.gif)

### Installation

1. Download Nix OS [minimal ISO](https://nixos.org/download).

2. Flash it to a USB drive:

```bash
sudo dd if=<path_to_nix_iso> of=<path_to_usb_drive> status=progress
```

> **Note** You can find the USB drive by using the command `lsblk`.

3. Boot it and run:

```bash
sh -c 'bash <(curl -s https://codeberg.org/supersas/nixos-config/raw/branch/main/files/installation/install.sh) <hostname> <partition>'
```

> **Note** Replace `<hostname>` and `<partition>` with your preferred values. See available hosts [here](hosts).

4. Reboot the system after installation:

```bash
reboot
```

5. Log in:

- **Username**: `maro`
- **Password**: `maro`

6. Open a **terminal** (`SUPER + 3`), and set your password:

```bash
passwd
```

7. Open **Element Desktop** (`SUPER + 4`), log in, then go to: **Settings > Apperance > Theme** and set it to `custom-theme`.

8. Generate an **SSH key**:

```bash
ssh-keygen -t ed25519 -a 100
```

9. Clone this repository to home directory:

```bash
git clone https://codeberg.org/supersas/nixos-config ~/nixos-config
```

## License

This project is licensed under the `MIT` License. See the [LICENSE](LICENSE) file for details.
