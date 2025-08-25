{
  lib,
  pkgs,
  ...
}: {
  programs = {
    # firefox.enable = true;
    dconf.enable = true;
    zsh.enable = true;

    nh = {
      enable = true;
      clean = {
        enable = true;
        extraArgs = "--keep-since 4d --keep 3";
      };
      flake = "/home/jojke/nix";
    };

    appimage = {
      enable = true;
      binfmt = true;
      package = pkgs.appimage-run.override {
        extraPkgs = pkgs: [pkgs.xorg.libxshmfence];
      };
    };
  };
}
