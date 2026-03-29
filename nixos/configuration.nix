{
  config,
  pkgs,
  ...
}: let
  unstable =
    import
    (builtins.fetchTarball "https://github.com/nixos/nixpkgs/tarball/master")
    # reuse the current configuration
    {config = config.nixpkgs.config;};
in {
  imports = [
    ./nixos-rebuild.nix
  ];
  nix = {
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 30d";
    };
    optimise.automatic = true;
    settings = {experimental-features = ["nix-command" "flakes"];};
  };

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking = {
    hostName = "nixos";
    networkmanager.enable = true;
  };

  hardware.bluetooth.enable = true;
  hardware.enableRedistributableFirmware = true;
  services.fwupd.enable = true;
  services.flatpak.enable = true;

  time.timeZone = "America/New_York";

  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # Enable the GNOME Desktop Environment.
  services.xserver.displayManager.gdm.enable = true;
  services.xserver.desktopManager.gnome.enable = true;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
    options = "ctrl:ctrl_modifier";
  };
  console.useXkbConfig = true;

  services.printing.enable = true;

  services.pulseaudio.enable = false;
  security.pki.certificateFiles = [
    /home/ktravis/ca.crt
    /home/ktravis/ptan-client.crt
    /home/ktravis/ptan-client.key
  ];
  security.rtkit.enable = true;
  security.sudo.extraRules = [
    # Allow rootless sudo for wheel group
    {
      groups = ["wheel"];
      commands = [
        {
          command = "ALL";
          options = ["SETENV" "NOPASSWD"];
        }
      ];
    }
  ];
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  users.users.ktravis = {
    isNormalUser = true;
    description = "Kyle";
    extraGroups = ["networkmanager" "wheel"];
    packages = with pkgs; [
      brave
      discord
      fzf
      gearlever
      go
      kitty
      python314
      uv
      lmstudio
      rustup
      stow

      # unstable.ollama-cuda
    ];
    shell = pkgs.zsh;
  };

  nixpkgs.overlays = [
    (self: super: {
      brave = super.brave.override {
        commandLineArgs = "--enable-features=TouchpadOverscrollHistoryNavigation";
      };
    })
  ];

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Install firefox.
  programs.firefox.enable = true;
  programs.zsh.enable = true;

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
  };

  # steam
  programs.steam.enable = true;
  hardware.steam-hardware.enable = true;

  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    acl
    attr
    bzip2
    curl
    e2fsprogs
    expat
    fontconfig
    freetype
    fribidi
    gcc
    harfbuzz
    libdrm
    libgbm
    libgcc
    libGL
    libgpg-error
    libsodium
    libssh
    libxkbcommon
    libxml2
    libnotify
    openssl
    stdenv.cc.cc
    stdenv.cc.cc.lib
    systemd
    util-linux
    wayland
    xorg.libX11
    xorg.libXcursor
    xorg.libXi
    xorg.libxcb
    xz
    zlib
    zstd
  ];

  programs.direnv = {
    enable = true;
    enableZshIntegration = true;
    nix-direnv.enable = true;
    settings = {
      hide_env_diff = true;
    };
  };

  environment.systemPackages = with pkgs; [
    cudaPackages_12_2.cudatoolkit
    alejandra
    alsa-lib
    curl
    gcc
    git
    gnome-tweaks
    gnomeExtensions.appindicator
    gnumake
    jq
    libnotify
    luajitPackages.luarocks
    nixd
    nix-output-monitor
    oh-my-zsh
    openssl
    pkg-config
    ripgrep
    steam-devices-udev-rules
    unstable.tailscale
    udev
    unzip
    vim
    vulkan-headers
    vulkan-loader
    vulkan-tools
    wl-clipboard
    wget
  ];

  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-emoji
    liberation_ttf
    fira-code
    fira-code-symbols
    mplus-outline-fonts.githubRelease
    dina-font
    proggyfonts
  ];
  services.tailscale.enable = true;
  services.logind = {lidSwitch = "suspend-then-hibernate";};
  services.systembus-notify.enable = true;

  hardware.graphics.enable = true;
  services.xserver.videoDrivers = ["nvidia"];
  hardware.nvidia = {
    open = false;
    modesetting.enable = true;
  };
  nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (builtins.lib.getName pkg) ["nvidia-settings" "nvidia-x11"];
  nixpkgs.config.nvidia.acceptLicense = true;

  systemd.sleep.extraConfig = ''
    HibernateDelaySec=7200
    AllowHibernation=yes
    AllowSuspendThenHibernate=yes
  '';

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.05"; # Did you read the comment?
}
