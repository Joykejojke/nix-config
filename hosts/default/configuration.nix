{
  pkgs,
  inputs,
  lib,
  ...
}: {
  imports = [
    ./hardware-configuration.nix

    ../../modules/nixos
  ];

  users.users.jojke = {
    isNormalUser = true;
    description = "jojke";
    extraGroups = ["networkmanager" "wheel" "music" "realtime" "docker" "jackaudio" "audio"];

    packages = with pkgs; [
      kdePackages.kate
      kdePackages.gwenview
    ];

    shell = pkgs.zsh;
  };

  # Enable automatic login for the user.
  # services.displayManager.autoLogin.enable = true;
  # services.displayManager.autoLogin.user = "jojke";

  home-manager = {
    extraSpecialArgs = {inherit inputs;};

    useUserPackages = true;
    useGlobalPkgs = true;

    users = {
      "jojke" = import ./home.nix;
    };

    backupFileExtension = "hm-backup";
  };

  # Do wybierania OS
  # Bootloader.
  boot = {
    loader.grub = {
      enable = true;
#       device = "/dev/sda";
      efiSupport = true;
      devices = ["nodev"];
      useOSProber = true;
      theme = lib.mkForce pkgs.catppuccin-grub;
    };
  };

  # Set your time zone.
  time.timeZone = "Europe/Warsaw";

  i18n = {
    defaultLocale = "en_GB.UTF-8";

    extraLocaleSettings = {
      LC_ADDRESS = "pl_PL.UTF-8";
      LC_IDENTIFICATION = "pl_PL.UTF-8";
      LC_MEASUREMENT = "pl_PL.UTF-8";
      LC_MONETARY = "pl_PL.UTF-8";
      LC_NAME = "pl_PL.UTF-8";
      LC_NUMERIC = "pl_PL.UTF-8";
      LC_PAPER = "pl_PL.UTF-8";
      LC_TELEPHONE = "pl_PL.UTF-8";
      LC_TIME = "pl_PL.UTF-8";
    };
  };

  console.keyMap = "pl2";

  security = {
    rtkit.enable = true;
    polkit.enable = true;
  };

  environment.systemPackages = with pkgs; [
    base16-schemes
    cargo
    clang
    cmake
    fzf
    gh
    git
    gnumake
    gcc
    gtk3
    home-manager
    killall
    wine
    winetricks
    just
  ];

  fonts.packages = with pkgs; [
    noto-fonts
    fira-code
    fira-code-symbols

    victor-mono
    nerd-fonts.jetbrains-mono
    nerd-fonts.ubuntu
    nerd-fonts.fira-code
    nerd-fonts.droid-sans-mono
  ];

  # xdg.portal = {
  #   enable = true;
  #   xdgOpenUsePortal = true;
  #   config = {
  #     common.default = ["kde"];
  #   };
  # };

  networking = {
    hostName = "jojke";

    networkmanager = {
      enable = true;
      insertNameservers = ["1.1.1.1"];
    };

    nftables.enable = true;
    firewall = {
      enable = false;
      allowedTCPPorts = [22 80 443];
      allowedUDPPortRanges = [
        {
          from = 4000;
          to = 4007;
        }
        {
          from = 8000;
          to = 8010;
        }
      ];
      rejectPackets = true;
    };
  };

  nixpkgs.config = {
    allowUnfree = true;
    allowUnfreePredicate = true;
  };

  nix.settings.experimental-features = ["nix-command" "flakes"];
  system.stateVersion = "24.11";
  #   system.stateVersion = "25.05";
}
