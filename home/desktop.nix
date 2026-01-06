{ config, pkgs, ... }:

{
  imports = [ ./shared.nix ];
  
  home.username = "harvywtf";
  home.homeDirectory = "/home/harvywtf";

  nixpkgs.config.allowUnfree = true;

  home.file = {
    ".config/awesome" = {
      source = ./awesome;
      recursive = true;
    };

    ".config/qtile" = {
      source = ./qtile;
      recursive = true;
    };

    ".config/picom/picom.conf".text = ''
      active-opacity = 1.000000;
      backend = "glx";
      fade-delta = 10;
      fade-exclude = [  ];
      fade-in-step = 0.028000;
      fade-out-step = 0.030000;
      fading = false;
      inactive-opacity = 1.000000;
      opacity-rule = [  ];
      shadow = false;
      shadow-exclude = [  ];
      shadow-offset-x = -15;
      shadow-offset-y = -15;
      shadow-opacity = 0.750000;
      vsync = true;
      unredir-if-possible = false;
      experimental-backends = true;
      wintypes: { dropdown_menu = { opacity = 1.000000; }; popup_menu = { opacity = 1.000000; }; };
    '';
  };


  # programs.rofi = {
  #   enable = true;
  #   font = "sans-serif";
  #   package = pkgs.rofi;
  #   modes = [
  #     "drun"
  #     "run"
  #     "window"
  #     "ssh"
  #   ];
  #   extraConfig = {
  #     show-icons = true;
  #   };
  # };

  # services.picom = {
  #   enable = true;
  #   backend = "glx";
  #   vSync = true;
  #   extraArgs = ["--experimental-backends"];
  #   settings = {
  #     xrender-sync-fence = true;
  #   };
  # };

  programs.wofi.enable = true;

  services.kanshi = {
    enable = true;
    systemdTarget = "";
    profiles = {
      undocked.outputs = [
        {
          criteria = "DP-1";
          mode = "1920x1080@144";
          position = "1920,0";
          status = "enable";
        }
        {
          criteria = "HDMI-A-1";
          mode = "1920x1080";
          position = "0,0";
          status = "enable";
        }
      ];
      docked.outputs = [
        {
          criteria = "DP-1";
          mode = "1920x1080@144";
          position = "1920,0";
          status = "enable";
        }
        {
          criteria = "HDMI-A-1";
          mode = "1920x1080";
          position = "0,0";
          status = "enable";
        }
      ];
    };
  };

  programs.home-manager.enable = true;
}
