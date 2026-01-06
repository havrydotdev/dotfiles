{ self, pkgs, config, ... }:

{
  nix.enable = false;
  environment.systemPackages = with pkgs; [
    vim
    devenv
    direnv
    air

    # beam
    gleam
    erlang_28
    beam28Packages.rebar3
    beam28Packages.elixir_1_19

    fastfetch
    mkalias
    thunderbird

    bun

    # zig
    zig_0_13
    zls

    # go
    go
    gopls
    golangci-lint
    delve

    nil
    nixfmt
    android-tools
    graphviz
    ngrok
    odin
    ols
    python311
    nodejs_24
    jdk
    typst
    typstyle
    tinymist
    qbe
    iosevka
    secretspec
    protobuf_29
    protoc-gen-go
    fyne
    ruff
    biome
    typescript-language-server
    superhtml
    python312Packages.black
    pyright
    php
  ];

  fonts.packages = with pkgs; [ nerd-fonts.iosevka-term ];

  nixpkgs.config.allowUnfree = true;

  nix.settings.experimental-features = "nix-command flakes";

  users.users.harvywtf = {
    name = "harvywtf";
    home = "/Users/harvywtf";
  };

  homebrew = {
    enable = true;
    casks = [
      "ungoogled-chromium"
      "telegram-desktop"
      "nikitabobko/tap/aerospace"
      "vlc"
      "gimp"
      "prismlauncher"
      "steam"
      "bruno"
      "iterm2"
      "vscodium"
    ];
    brews = [
      "mysql"
      "helix"
    ];
  };

  environment.systemPath = [
    "$HOME/.config/composer/vendor/bin"
  ];

  system.primaryUser = "harvywtf";

  system.configurationRevision = self.rev or self.dirtyRev or null;

  system.stateVersion = 6;

  nixpkgs.hostPlatform = "aarch64-darwin";

  # Add ability to used TouchID for sudo authentication
  # security.pam.services.sudo_local.touchIdAuth = true;
}
