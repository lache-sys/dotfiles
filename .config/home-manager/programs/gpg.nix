{
  config,
  pkgs,
  ...
}:

{
  programs = {
    gpg = {
      enable = true;
      package = pkgs.gnupg_25_experimental;
    };
  };
}
