{
  config,
  pkgs,
  ...
}:

{
  services = {
    clamav = {
      daemon = {
        enable = true;
      };
      scanner = {
        enable = true;
      };
    };
  };
}
