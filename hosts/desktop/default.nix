{
  config,
  pkgs,
  inputs,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
    inputs.home-manager.nixosModules.default
  ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos"; # Define your hostname.

  networking.wireless.iwd.enable = true;
  networking.wireless.iwd.settings = {
    IPv6 = {
      Enabled = true;
    };
    Settings = {
      AutoConnect = true;
    };
  };

  fileSystems."/mnt/yeezus" = {
    device = "/dev/disk/by-uuid/78BA5594BA554FAC";
    fsType = "ntfs";
    options = [
      "users"
      "nofail"
      "exec"
      "rw"
    ];
  };

  fileSystems."/mnt/yandhi" = {
    device = "/dev/disk/by-uuid/56AB75DF353EB629";
    fsType = "ntfs";
    options = [
      "users"
      "nofail"
      "exec"
      "rw"
    ];
  };

  time.timeZone = "Europe/Kyiv";

  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "uk_UA.UTF-8";
    LC_IDENTIFICATION = "uk_UA.UTF-8";
    LC_MEASUREMENT = "uk_UA.UTF-8";
    LC_MONETARY = "uk_UA.UTF-8";
    LC_NAME = "uk_UA.UTF-8";
    LC_NUMERIC = "uk_UA.UTF-8";
    LC_PAPER = "uk_UA.UTF-8";
    LC_TELEPHONE = "uk_UA.UTF-8";
    LC_TIME = "uk_UA.UTF-8";
  };

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true; # Open ports in the firewall for Steam Remote Play
    dedicatedServer.openFirewall = true; # Open ports in the firewall for Source Dedicated Server
  };

  programs.zsh.enable = true;
  users.defaultUserShell = pkgs.zsh;

  # enable for awesomewm
  # services.picom.enable = true;

  services.displayManager.ly.enable = true;
  services.xserver = {
    enable = true;

    windowManager.awesome = {
      enable = false;
      luaModules = with pkgs; [
        luaPackages.luarocks # is the package manager for Lua modules
        luaPackages.luadbi-mysql # Database abstraction layer
        lua52Packages.lgi
      ];
    };
  };

  services.xserver.windowManager.qtile = {
     enable = true;
     extraPackages = python3Packages: with python3Packages; [
       qtile-extras
     ];
   };

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  hardware.graphics = {
    enable = true;
  };

  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    modesetting.enable = true;

    powerManagement.enable = true;
    powerManagement.finegrained = false;

    open = false;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };

  users.users.harvywtf = {
    isNormalUser = true;
    description = "Havrylenko Ivan";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
  };

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  services.hardware.openrgb.enable = true;

  nixpkgs.config.allowUnfree = true;

  nix.settings.trusted-users = [
    "root"
    "harvywtf"
  ];

  programs.nix-ld.enable = true;
  programs.firefox.enable = true;

  environment.systemPackages = with pkgs; [
    ghostty
    helix
    svelte-language-server
    lua-language-server
    chromium
    openrgb-with-all-plugins
    go
    zls
    zig
    nil
    stylua
    typescript-language-server
    ty
    ruff
    lua
    lua52Packages.lgi
    python3
    impala
    telegram-desktop
    devenv
    direnv
    go
    gopls
    golangci-lint
    delve
    bun
    mypy
    python313Packages.qtile
    python313Packages.pip
    qutebrowser
    fastfetch
    telegram-desktop
    kotlin-language-server
    ktfmt
    jdk
    gh
    pkg-config
    libGL
    protobuf_29
    protoc-gen-go
    gcc
    prismlauncher
    libdeflate
    zlib    
  ];

  system.stateVersion = "25.11"; # Did you read the comment?
}
