# Package placement rule:
# - environment.systemPackages: admin / hardware tools, and anything root needs too.
# - home-manager home.packages: the user's own apps and development tools.
{ pkgs, ... }:
{
  environment = {
    systemPackages = with pkgs; [
      bubblewrap
      cachix
      caligula
      evtest
      file
      jq
      libnotify
      lsof
      ncdu
      python314
      ripgrep
      tree
      unzip
      xxd
      zip
    ];
    localBinInPath = true;
  };

  programs = {
    fish.enable = true;
    git.enable = true;
    nix-ld = {
      enable = true;
      libraries = with pkgs; [
        alsa-lib
        attr
        cacert
        curl
        glib
        libglvnd
        libssh
        openssl
        stdenv.cc.cc
        systemd
        util-linux
        zlib
      ];
    };
  };
}
