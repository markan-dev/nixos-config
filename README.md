# NixOS Config

<!--toc:start-->
- [NixOS Config](#nixos-config)
  - [Overview](#overview)
    - [Home Modules](#home-modules)
      - [Core](#core)
      - [Programs](#programs)
    - [Hosts](#hosts)
    - [NixOS Modules](#nixos-modules)
      - [Core](#core-1)
      - [Programs](#programs-1)
    - [Packages](#packages)
      - [Utils](#utils)
      - [Wrapped](#wrapped)
    - [Users](#users)
    - [Dev Shells](#dev-shells)
  - [Installation](#installation)
  - [License](#license)
<!--toc:end-->

## Overview

![showcase](./example/showcase.gif)

**NixOS Config** is a **Nix flake** with system configuration organized
with modules using the [dendritic pattern](https://github.com/mightyiam/dendritic).

[Modules](modules) are separated into:

- [home modules](modules/homeModules)
- [hosts](modules/hosts)
- [nixos modules](modules/nixosModules)
- [packages](modules/packages)
- [users](modules/users)

### Home Modules

They can be included in your user config `modules/users/<username>/home.nix`

#### Core

There are things like dark-theme, default-apps, pointer-cursor, and general user
config.

You can import all of them using [common-features module](modules/homeModules/core/common.nix).

#### Programs

These are program modules, you can install a program on your machine by
importing its module.

### Hosts

There are your machine definitions. Each host should contain 4 files:

- `configuration.nix` with host config
- `disko.nix` with [disko](https://github.com/nix-community/disko) config
- `hardware-configuration.nix` with your hardware config

> **Note** You can view your generated hardware config by running
> `nixos-generate-config --show-hardware-config` or find one in
> [nixos hardware repo](https://github.com/NixOS/nixos-hardware)

### NixOS Modules

#### Core

Similarly to [home modules](modules/homeModules) there are things like
Bluetooth, network, graphics, fonts, sound, scanning, printing, etc.

You can import all of them using [common-features module](modules/nixosModules/core/common.nix).

#### Programs

As with [home modules](modules/homeModules) these are program modules, you can
install a program on your machine by importing its module.

### Packages

There are custom package definitions.

#### Utils

There are custom bash scripts for things like changing volume or brightness with
notification and utility scripts like
[`create-zip.nix`](modules/packages/utils/general/create-zip.nix) or
[`new-dev-shell.nix`](modules/packages/utils/general/new-dev-shell.nix)

Some programs need additional packages to work i.e. fish with `fzf` plug-in needs
the `fzf` itself.

#### Wrapped

There are packages from nixpkgs wrapped with additional dependencies, flags, and
configuration ([niri](modules/packages/wrapped/niri.nix) and
[zen-browser](modules/packages/wrapped/zen-browser.nix)) you can access them
using `let-in` block with
`pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};`.

### Users

This directory contains user configs. Each user should have following files:

- `home.nix` with user packages, config etc.
- `nixos.nix` with system-level user config (groups, initial password and shell)

> **Note** Optionally you can add your wallpaper file there and refer to it in
> your `home.nix` file

### Dev Shells

In [devShells](devShells) directory you can find dev shells used by
[`new-dev-shell.nix`](modules/packages/utils/general/new-dev-shell.nix) script
which can be invoked from terminal by using the `nds` command.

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
