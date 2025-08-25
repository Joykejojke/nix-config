{pkgs, ...}: {
  home.packages = with pkgs; [
    lutris
    (prismlauncher.override {
      jdks = [
        zulu8
        zulu17
        zulu
      ];
    })
  ];
}
