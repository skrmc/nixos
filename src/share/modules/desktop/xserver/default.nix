{
  config,
  lib,
  pkgs,
  user,
  ...
}:
let
  cfg = config.profiles.desktop;
in
{
  config = lib.mkIf (cfg.type == "xserver") {
    profiles.desktop.terminal = lib.mkDefault "alacritty";

    services.xserver = {
      enable = true;
      displayManager.startx = {
        enable = true;
        generateScript = true;
      };
      windowManager.i3.enable = true;
    };

    xdg.portal = {
      enable = true;
      extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
      config.common.default = [ "gtk" ];
    };

    home-manager.users.${user} = {
      home.packages = with pkgs; [
        arandr
        xclip
        xev
        xkill
        xrandr
      ];

      xsession = {
        enable = true;
        windowManager.i3 = {
          enable = true;
          config = {
            modifier = "Mod4";
            inherit (cfg) terminal;
            menu = "dmenu_run -i";
            keybindings = lib.mkOptionDefault {
              "Mod4+space" = null;
              "Mod4+v" = "exec --no-startup-id ${lib.getExe' pkgs.clipmenu "clipmenu"} -i";
            };
            window.titlebar = false;
            floating.titlebar = false;
            bars = [ { statusCommand = lib.getExe pkgs.i3status; } ];
            defaultWorkspace = "workspace number 1";
          };
        };
      };

      xdg.configFile."xdg-terminals.list".text = "Alacritty.desktop\n";

      services.clipmenu = {
        enable = true;
        launcher = lib.getExe' pkgs.dmenu "dmenu";
      };

      stylix.targets = {
        alacritty.enable = true;
        i3.enable = true;
        xresources.enable = true;
      };

      programs = {
        alacritty = {
          enable = true;
          settings = {
            window.padding = {
              x = 10;
              y = 10;
            };
            selection.save_to_clipboard = true;
            mouse.bindings = [
              {
                mouse = "Right";
                action = "Paste";
              }
            ];
          };
        };
        i3status.enable = true;
      };
    };
  };
}
