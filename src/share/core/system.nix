{ host, ... }:
{
  networking.hostName = host;

  time.timeZone = "America/Chicago";
  i18n.defaultLocale = "en_US.UTF-8";

  zramSwap.enable = true;
  hardware.uinput.enable = true;

  services = {
    openssh = {
      enable = true;
      openFirewall = false;
      settings = {
        PermitRootLogin = "no";
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
      };
    };
    fwupd.enable = true;
    earlyoom.enable = true;
    journald.settings.Journal.SystemMaxUse = "500M";
  };

  documentation.man.cache.enable = false;
}
