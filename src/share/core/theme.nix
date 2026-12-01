{
  config,
  lib,
  pkgs,
  user,
  ...
}:
let
  hasDesktop = config.profiles.desktop.type != null;
in
{
  stylix = {
    enable = true;
    autoEnable = false;
    polarity = "dark";
    base16Scheme = "${config.stylix.inputs.tinted-schemes}/base16/kanagawa-dragon.yaml";

    cursor = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Classic";
      size = 24;
    };

    fonts = {
      serif = {
        package = pkgs.ibm-plex;
        name = "IBM Plex Serif";
      };
      sansSerif = {
        package = pkgs.ibm-plex;
        name = "IBM Plex Sans";
      };
      monospace = {
        package = pkgs.maple-mono.NF-CN;
        name = "Maple Mono NF CN";
      };
      emoji = {
        package = pkgs.noto-fonts-color-emoji;
        name = "Noto Color Emoji";
      };
      sizes = {
        desktop = 10;
        applications = 10;
        terminal = 12;
      };
    };

    icons = {
      enable = true;
      package = pkgs.papirus-icon-theme;
      light = "Papirus";
      dark = "Papirus-Dark";
    };
  };

  # Headless hosts need no fonts. noto-fonts-color-emoji comes from enableDefaultPackages.
  fonts = lib.mkIf hasDesktop {
    enableDefaultPackages = true;
    packages = with pkgs; [
      ibm-plex
      maple-mono.NF-CN
    ];
  };

  home-manager.users.${user} = lib.mkIf hasDesktop {
    stylix.targets.gtk.enable = true;

    dconf.settings."org/gnome/desktop/interface".color-scheme =
      if config.stylix.polarity == "dark" then "prefer-dark" else "default";
  };
}
