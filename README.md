# NixOS Config

<!--toc:start-->

- [NixOS Config](#nixos-config)
  - [Overview](#overview)
    - [Important Directories](#important-directories)
    - [Installation](#installation)
  - [License](#license)
<!--toc:end-->

## Overview

**NixOS Config** is a **Nix flake** with system configuration organized
with modules.

![showcase](./example/showcase.gif)

### Important Directories

- [Host-specific config](./hosts)
- [Common host config](./modules/nixos/common.nix).
- [User-specific config](./users)
- [Common user modules](./modules/home_manager/common.nix) and
- [Default app config](./modules/home_manager/global/cmd.nix)
- [Keybinds](./modules/home_manager/programs/hyprland/keymaps.nix)
- [Utility scripts](./modules/home_manager/global/scripts.nix)

### Installation

Download NixOS [minimal ISO](https://nixos.org/download).

Flash it to USB drive:

```bash
sudo dd if=<path_to_nix_iso> of=<path_to_usb_drive> status=progress
```

> **Note** You can find the USB drive by using the command `lsblk`.

Boot it and run:

```bash
sh -c 'bash <(curl -s https://codeberg.org/supersas/nixos-config/raw/branch/main/files/installation/install.sh) <hostname> <partition>'
```

> **Note** Replace `<hostname>` and `<partition>` with your preferred values. See available [hosts](hosts).

Reboot the system after installation:

```bash
reboot
```

Log in:

- **Username**: `maro`
- **Password**: `maro`

Open a **terminal** (`SUPER + 3`), and set your password:

```bash
passwd
```

Open **Element Desktop** (`SUPER + 4`), log in, then go to:
**Settings > Appearance > Theme** and set it to `custom-theme`.

Generate an **SSH key**:

```bash
ssh-keygen -t ed25519 -a 100
```

Clone this repository to home directory:

```bash
git clone https://codeberg.org/supersas/nixos-config ~/nixos-config
```

## License

This project is licensed under the `MIT` License.
See the [LICENSE](./LICENSE) file for details.
