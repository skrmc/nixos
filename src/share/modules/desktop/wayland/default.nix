{
  config,
  lib,
  pkgs,
  user,
  ...
}:
let
  cfg = config.profiles.desktop;

  niri = pkgs.niri.overrideAttrs (old: {
    patches = (old.patches or [ ]) ++ [
      ../patches/niri/floating-on-top.patch
      ../patches/niri/focus-column-tiling.patch
      ../patches/niri/scanout-notify.patch
    ];
    doCheck = false;
  });

  # Copy the config into the store and validate it at build time.
  niriConfig = pkgs.runCommand "niri-config" { } ''
    cp -r ${../config/niri} $out
    ${lib.getExe niri} validate -c $out/config.kdl
  '';
in
{
  config = lib.mkIf (cfg.type == "wayland") {
    profiles.desktop.terminal = lib.mkDefault "foot";

    environment.sessionVariables.NIXOS_OZONE_WL = "1";

    programs.niri = {
      enable = true;
      package = niri;
      useNautilus = false;
    };

    xdg.portal = {
      extraPortals = [ pkgs.xdg-desktop-portal-termfilechooser ];
      config.niri."org.freedesktop.impl.portal.FileChooser" = lib.mkForce "termfilechooser";
    };

    home-manager.users.${user} = {
      home.packages = with pkgs; [
        swaybg
        wl-clipboard
        wl-mirror
        xwayland-satellite
      ];

      programs = {
        fuzzel = {
          enable = true;
          settings = {
            main = {
              horizontal-pad = 20;
              vertical-pad = 15;
              width = 30;
            };
            border = {
              width = 2;
              radius = 8;
            };
          };
        };
        foot = {
          enable = true;
          settings = {
            main = {
              pad = "20x20";
              selection-target = "both";
              initial-window-size-pixels = "960x640";
            };
            scrollback.lines = 10000;
            cursor = {
              style = "beam";
              blink = "yes";
            };
            mouse-bindings = {
              clipboard-paste = "BTN_RIGHT";
              select-extend = "none";
            };
            csd.hide-when-maximized = "yes";
          };
        };
      };

      services = {
        mako = {
          enable = true;
          settings = {
            markup = true;
            actions = true;
            max-visible = 3;
            default-timeout = 0;
            border-radius = 8;
            border-size = 2;
            padding = "8,10";
            on-button-middle = "dismiss-all";
          };
        };
        cliphist = {
          enable = true;
          allowImages = true;
        };
      };

      stylix.targets = {
        foot.enable = true;
        fuzzel = {
          enable = true;
          fonts.override.sizes.popups = 13;
        };
        mako = {
          enable = true;
          fonts.override.sizes.popups = 10;
        };
      };

      xdg.configFile = {
        niri = {
          force = true;
          recursive = true;
          source = niriConfig;
        };
        "xdg-terminals.list".text = "foot.desktop\n";
        "xdg-desktop-portal-termfilechooser/config".text = ''
          [filechooser]
          cmd=${pkgs.xdg-desktop-portal-termfilechooser}/share/xdg-desktop-portal-termfilechooser/yazi-wrapper.sh
          default_dir=$HOME
          env=TERMCMD=foot --app-id=filechooser
          open_mode=suggested
          save_mode=last
        '';
      };
    };
  };
}
