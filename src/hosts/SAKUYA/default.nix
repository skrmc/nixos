{
  imports = [ ./hardware-configuration.nix ];

  system.stateVersion = "25.11";

  profiles = {
    personal.enable = true;
    container.enable = true;
    nvidia.enable = true;
  };

  services.logind.settings.Login.HandleLidSwitch = "ignore";
}
