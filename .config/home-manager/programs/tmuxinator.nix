{ config, pkgs, ... }:

{
  programs = {
    tmux = {
      tmuxinator = {
        enable = true;
        projects = {
          aptall = {
            name = "aptall";
            root = "~/Downloads";
            windows = [
              {
                editor = {
                  layout = "tiled";
                  panes = [
                    "ssh PBS"
                    "ssh Proxmox"
                    "ssh SoniqBoom"
                    "ssh TrueNAS"
                  ];
                };
              }
            ];
          };
          quarter = {
            name = "quarter";
            root = "~/Downloads";
            windows = [
              {
                editor = {
                  layout = "tiled";
                  panes = [
                    "clear"
                    "clear"
                    "clear"
                    "clear"
                  ];
                };
              }
            ];
          };
        };
      };
    };
  };
}
