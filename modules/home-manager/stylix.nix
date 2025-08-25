{
  pkgs,
  inputs,
  lib,
  ...
}: {
    imports = [
        inputs.stylix.nixosModules.stylix
    ];
    stylix = {
        autoEnable = false;
        
        targets = {
            waybar.enable = true;
            kitty.enable = true;
            mangohud.enable = true;
            mpv.enable = true;
            mako.enable = true;
            nixos-icons.enable = true;
            starship.enable = true;
            zellix.enable = true;
            zen-browser.enable = true;
            # kde.enable = lib.mkForce false;        
            # qt.enable = lib.mkForce false;

        };
    };
}