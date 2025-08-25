{
  pkgs,
  inputs,
  ...
}: {
  imports = [
    ./art.nix
    ./eza.nix
    ./games.nix
    ./kitty.nix
    ./rofi.nix
    ./spicetify.nix
    ./starship.nix
    ./zellij.nix
    ./zoxide.nix
    ./zsh.nix
  ];

  home.packages = with pkgs; [
    baobab
    chromium
    fastfetch
    gitui
    htop
    lf
    man
    mpv
    playerctl
    python3
    vesktop
    vscode

    inputs.zen-browser.packages."${system}".default
  ];
}
