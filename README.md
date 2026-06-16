# NixOS Config

<!--toc:start-->
- [NixOS Config](#nixos-config)
  - [Overview](#overview)
  - [Installation](#installation)
  - [License](#license)
<!--toc:end-->

## Overview

![showcase](./examples/showcase.gif)

**NixOS Config** is a **Nix flake** with system configuration using the
[dendritic pattern](https://github.com/mightyiam/dendritic).

## Installation

Download NixOS [minimal ISO](https://nixos.org/download).

Flash it to USB drive:

```bash
sudo dd if=<path_to_nix_iso> of=<path_to_usb_drive> status=progress
```

> **Note** You can find the USB drive by using the command `lsblk`.

Boot it and run [installation script](install.sh):

```bash
sh -c 'bash <(curl -s
https://codeberg.org/markan/nixos-config/raw/branch/main/install.sh) <hostname>
<partition>'
```

> **Note** Replace `<hostname>` and `<partition>` with your preferred values.
> See available [hosts](modules/hosts).

Reboot the system after installation:

```bash
reboot
```

Log in:

- **Username**: `maro`
- **Password**: `maro`

Open a **terminal** (`SUPER + T`), and set your password:

```bash
passwd
```

Generate an **SSH key**:

```bash
ssh-keygen -t ed25519 -a 100
```

Clone this repository to home directory:

```bash
git clone https://codeberg.org/markan/nixos-config ~/nixos-config
```

## License

This project is licensed under the `MIT` License.
See the [LICENSE](./LICENSE) file for details.
