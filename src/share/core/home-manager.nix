{
  lib,
  pkgs,
  user,
  ...
}:
{
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    sharedModules = [
      {
        home.stateVersion = lib.mkDefault "26.05";

        # stylix.autoEnable is inherited from the NixOS-level setting.
        stylix.targets = {
          btop.enable = true;
          helix.enable = true;
          yazi.enable = true;
        };

        home.sessionVariables = {
          EDITOR = "nano";
          VISUAL = "nano";
        };

        programs = {
          helix = {
            enable = true;
            settings = {
              editor.lsp.display-inlay-hints = true;
              editor.clipboard-provider = "termcode";
            };
          };
          btop = {
            enable = true;
            settings.theme_background = false;
          };
          bash.enable = true;
          fish = {
            enable = true;
            shellAliases = {
              ls = "ls --color=auto";
              ll = "ls --color=auto -lha";
              bld = "nh os switch";
              cln = "nh clean all";
            };
          };
          # Shell integrations are on by default (home.shell.enableShellIntegration).
          direnv = {
            enable = true;
            nix-direnv.enable = true;
          };
          zoxide.enable = true;
          git = {
            enable = true;
            settings = {
              core.pager = "cat";
              init.defaultBranch = "main";
              push.autoSetupRemote = true;
              pull.rebase = true;
            };
          };
          tmux = {
            enable = true;
            escapeTime = 0;
            historyLimit = 10000;
            terminal = "tmux-256color";
            mouse = true;
            extraConfig = ''
              set -g renumber-windows on
              set -g set-clipboard on
            '';
          };
          yazi = {
            enable = true;
            shellWrapperName = "y";
          };
        };
      }
    ];

    users = {
      root = { };
      ${user} = {
        home.packages = with pkgs; [
          aria2
          ffmpeg
          gh
          imagemagick
          nixfmt
          poppler-utils
          rclone
        ];

        programs.atuin = {
          enable = true;
          daemon.enable = true;

          flags = [
            "--disable-up-arrow"
            "--bind-ai-resume"
          ];

          settings = {
            enter_accept = false;

            threads = {
              capture = true;
              filter_mode = "workspace";
            };
          };
        };

        programs.git.settings.user = {
          name = "Yejia Zhang";
          email = "Yejia995@gmail.com";
        };
      };
    };
  };
}
