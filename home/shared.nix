{
  config,
  pkgs,
  lib,
  ...
}:

{
  home.stateVersion = "25.11";

  home.file = {
    ".config/ghostty/config".text = ''
      theme = Gruvbox Dark
      cursor-style = block
      shell-integration-features = no-cursor
      window-decoration = none    
    '';
    
    ".config/helix" = {
      source = ./helix;
      recursive = true;
    };
  };
   
  home.sessionVariables = {
    EDITOR = "hx";
    TERMINAL = "ghostty";
  };
  
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    initContent = lib.mkOrder 1500 "fastfetch";
        
    shellAliases = {
      ll = "ls -l";
      update = "sudo nixos-rebuild switch --flake ~/.config/nixos#nixos";
      config = "hx ~/.config/nixos";
    };

    oh-my-zsh = {
      enable = true;
      plugins = [
        "git"
      ];
      theme = "robbyrussell";
    };

    history.size = 10000;
  };
 
  programs.git = {
    enable = true;
    userName = "Ivan Havrylenko";
    userEmail = "havrylenko.inbox@gmail.com";
  };
}
