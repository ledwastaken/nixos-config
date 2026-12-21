# Home Manager configuration.
{ pkgs, ... }:

{
  home.username = "louis";
  home.homeDirectory = "/home/louis";

  programs.alacritty = {
     enable = true;
     theme = "alacritty_0_12";
     settings = {
       cursor = {
         style = {
           shape = "Underline";
           blinking = "On";
         };
         blink_interval = 500;
         blink_timeout = 0;
       };
       window = {
         opacity = 0.8;
         padding = {
           x = 2;
           y = 2;
         };
       };
       font = {
         normal = {
           family = "JetBrainsMono Nerd Font";
           style = "Regular";
         };
         size = 6.0;
       };
     };
  };

  programs.bash = {
    enable = true;

    initExtra = ''
      PS1='\[\e[0;94m\]\w\[\e[0m\] '
    '';
  };

  programs.feh.enable = true;

  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "LED";
        email = "ledwastaken@proton.me";
      };
    };
    signing = {
      format = "ssh";
      signByDefault = true;
    };
  };

  programs.opencode = {
    enable = true;
    cli.theme.name = "system";
  };

  programs.vscodium = {
    enable = true;
    profiles.default = {
      extensions = with pkgs.vscode-extensions; [
        rust-lang.rust-analyzer
        jnoortheen.nix-ide
        tamasfe.even-better-toml
        vscodevim.vim
      ];
      userSettings = ./vscodium/settings.json;
    };
  };

  services.picom.enable = true;

  services.polybar = {
    enable = true;
    script = "";
  };

  home.file.".config/i3/config".source = ./i3/config;
  home.file.".config/polybar/config.ini".source = ./polybar/config.ini;
  home.file.".config/polybar/launch.sh".source = ./polybar/launch.sh;
  home.file.".config/polybar/disk.sh".source = ./polybar/disk.sh;
  home.file.".config/wallpapers/asian-urban-mystery.jpg".source = ./wallpapers/asian-urban-mystery.jpg;
  home.file.".config/wallpapers/skyrocket.png".source = ./wallpapers/skyrocket.png;

  home.packages = with pkgs; [
    discord
    scrot
    xclip
    fastfetch
    neovim

    clang-tools
    clang
  ];

  # This value determines the Home Manager release that your
  # configuration is compatible with. This helps avoid breakage
  # when a new Home Manager release introduces backwards
  # incompatible changes.
  #
  # You can update Home Manager without changing this value. See
  # the Home Manager release notes for a list of state version
  # changes in each release.
  home.stateVersion = "26.05";
}
