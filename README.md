# dotfiles

## Install

```bash
git clone https://github.com/ktravis/dotfiles
cd dotfiles
stow .
```

## NixOS System Configuration

/etc/nixos/configuration.nix

```nix
{
  config,
  pkgs,
  ...
}: {
  imports = [
    /etc/nixos/hardware-configuration.nix
    "${
      builtins.fetchGit {
        url = "https://github.com/NixOS/nixos-hardware.git";
        rev = "9ed85f8afebf2b7478f25db0a98d0e782c0ed903";
      }
    }/omen/15-en0002np"
    /home/ktravis/nixos/configuration.nix
  ];
}
```
