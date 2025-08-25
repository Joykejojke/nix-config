{
  inputs,
  pkgs,
  lib,
  ...
}: let
  spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.system};
in {
  # import the flake's module for your system
  imports = [inputs.spicetify-nix.homeManagerModules.default];

  # configure spicetify :)
  programs.spicetify = {
    enable = true;
    theme = lib.mkForce spicePkgs.themes.comfy;
    colorScheme = lib.mkForce "rose-pine-moon";

    enabledExtensions = with spicePkgs.extensions; [
      betterGenres
      bookmark
      fullAlbumDate
      hidePodcasts
      playNext
      powerBar
      shuffle # shuffle+ (special characters are sanitized out of ext names)
      songStats
      wikify
    ];

    enabledCustomApps = with spicePkgs.apps; [
      localFiles
      lyricsPlus
    ];
  };

  home.packages = with pkgs; [
    # spotify
  ];
}
