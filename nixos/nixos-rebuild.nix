{
  config,
  pkgs,
  ...
}: {
  environment.systemPackages = with pkgs; [
    (writeShellScriptBin "nixos-rebuild.sh" ''
      # A rebuild script that commits on a successful build
      set -e

      # Edit your config
      $EDITOR ~/dotfiles/nixos/configuration.nix

      # cd to your config dir
      pushd ~/dotfiles/nixos/

      # Early return if no changes were detected (thanks @singiamtel!)
      if git diff --quiet '*.nix'; then
          echo "No changes detected, exiting."
          popd
          exit 0
      fi

      # Autoformat your nix files
      alejandra . &>/dev/null \
        || ( alejandra . ; echo "formatting failed!" && exit 1)

      # Shows your changes
      git diff -U0 '*.nix'

      echo "NixOS Rebuilding..."

      # Rebuild, output simplified errors, log trackebacks
      sudo nixos-rebuild switch &>nixos-switch.log || (cat nixos-switch.log | grep --color error && exit 1)

      # Get current generation metadata
      current=$(nixos-rebuild list-generations --json | jq '.[] | select (.current == true) | "\(.generation)"')

      # Commit all changes witih the generation metadata
      git commit -am "$current"

      # Back to where you were
      popd

      # Notify all OK!
      notify-send -e "NixOS Rebuilt OK!" --icon=software-update-available
    '')
  ];
}
