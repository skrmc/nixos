{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.profiles.laptop;
  threshold =
    default:
    lib.mkOption {
      type = lib.types.nullOr lib.types.ints.unsigned;
      inherit default;
      description = "TLP battery charge threshold; null leaves it unset.";
    };
in
{
  options.profiles.laptop = {
    enable = lib.mkEnableOption "laptop power management";
    chargeThreshold = {
      start = threshold 70;
      stop = threshold 80;
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      hostapd
      powertop
    ];

    services.tlp = {
      enable = true;
      settings = lib.filterAttrs (_: v: v != null) {
        START_CHARGE_THRESH_BAT0 = cfg.chargeThreshold.start;
        STOP_CHARGE_THRESH_BAT0 = cfg.chargeThreshold.stop;
      };
    };
  };
}
