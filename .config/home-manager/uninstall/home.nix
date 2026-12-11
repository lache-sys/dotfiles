{
  config,
  pkgs,
  inputs,
  lib,
  ...
}:

{
  home = {
    username = "lache-sys";
    homeDirectory = if pkgs.stdenv.hostPlatform.isDarwin then "/Users/lache-sys" else "/home/lache-sys";
    stateVersion = "26.11";
    sessionPath = [
    ];
    sessionVariables = {
    };
    packages = [
    ];
    activation = {
    };
    file = {
    };
  };
  fonts = {
    fontconfig = {
      enable = true;
    };
  };
  manual = {
    manpages = {
      enable = false;
    };
  };
  programs = {
    home-manager = {
      enable = true;
    };
  };
}
