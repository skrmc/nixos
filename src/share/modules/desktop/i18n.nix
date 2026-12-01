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
  config = lib.mkIf (cfg.type != null) {
    home-manager.users.${user} = {
      stylix.targets.fcitx5.enable = true;

      i18n.inputMethod = {
        enable = true;
        type = "fcitx5";
        fcitx5 = {
          waylandFrontend = cfg.type == "wayland";
          addons = with pkgs; [
            qt6Packages.fcitx5-chinese-addons
            fcitx5-pinyin-moegirl
            fcitx5-pinyin-zhwiki
          ];
          settings = {
            addons = {
              pinyin.globalSection = {
                CloudPinyinEnabled = "True";
                CloudPinyinIndex = 2;
              };
              cloudpinyin.globalSection.Backend = "Google";
              punctuation.globalSection.HalfWidthPuncAfterLetterOrNumber = "False";
            };
            globalOptions = {
              "Hotkey/TriggerKeys"."0" = "Super+space";
              Behavior.ShareInputState = "All";
            };
            inputMethod = {
              GroupOrder."0" = "Default";
              "Groups/0" = {
                Name = "Default";
                "Default Layout" = "us";
                DefaultIM = "keyboard-us";
              };
              "Groups/0/Items/0".Name = "keyboard-us";
              "Groups/0/Items/1".Name = "pinyin";
            };
          };
        };
      };
    };

    # Noto CJK sans/serif already come from fonts.enableDefaultPackages.
    fonts.packages = [ pkgs.lxgw-wenkai ];
  };
}
