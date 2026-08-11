# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  nix.settings.experimental-features = [
  "nix-command"
  "flakes"
];
  programs.niri.enable = true;

  # ============================================================
  # BOOT
  # ============================================================

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Latest kernel
  boot.kernelPackages = pkgs.linuxPackages_latest;


  # ============================================================
  # NETWORK
  # ============================================================

  networking.hostName = "nixos";

  # NetworkManager = the only network manager
  networking.networkmanager.enable = true;
  services.openssh.enable = true;
  
  # GUI tray applet for NetworkManager
  # This is NOT another network manager.

  # ============================================================
  # NVIDIA SETTINGS
  # ============================================================

  services.xserver.videoDrivers = [ "nvidia" ];

    hardware.nvidia = {
        modesetting.enable = true;

        open = false;

        nvidiaSettings = true;

        powerManagement.enable = true;

        prime = {
            offload.enable = true;
            offload.enableOffloadCmd = true;

            intelBusId = "PCI:0:2:0";
            nvidiaBusId = "PCI:1:0:0";
        };

        dynamicBoost.enable = true;
    };

  # ============================================================
  # HARDWARE
  # ============================================================

  hardware.bluetooth.enable = true;

  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;


  # ============================================================
  # TIME / LOCALE
  # ============================================================

  time.timeZone = "Asia/Kolkata";

  i18n.defaultLocale = "en_GB.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_IN";
    LC_IDENTIFICATION = "en_IN";
    LC_MEASUREMENT = "en_IN";
    LC_MONETARY = "en_IN";
    LC_NAME = "en_IN";
    LC_NUMERIC = "en_IN";
    LC_PAPER = "en_IN";
    LC_TELEPHONE = "en_IN";
    LC_TIME = "en_IN";
  };


  # ============================================================
  # DISPLAY / NIRI
  # ============================================================

  # XWayland support
  services.xserver.enable = true;

  # SDDM login manager
  services.displayManager.sddm.enable = true;


  # ============================================================
  # KEYBOARD
  # ============================================================

  services.xserver.xkb = {
    layout = "gb";
    variant = "";
  };

  console.keyMap = "uk";


  # ============================================================
  # PRINTING
  # ============================================================

  services.printing.enable = true;


  # ============================================================
  # AUDIO
  # ============================================================

  services.pulseaudio.enable = false;

  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;

    alsa.enable = true;
    alsa.support32Bit = true;

    pulse.enable = true;

    # JACK support if needed later:
    # jack.enable = true;
  };


  # ============================================================
  # USER
  # ============================================================

  users.users.roeduck = {
    isNormalUser = true;
    description = "roeduck";

    extraGroups = [
      "networkmanager"
      "wheel"
      "video"
      "audio"
    ];

    packages = with pkgs; [
      kdePackages.kate
    ];
  };


  # ============================================================
  # BROWSERS / SHELL
  # ============================================================

  programs.firefox.enable = true;
  programs.fish.enable = true;
  programs.starship.enable = true;


  # ============================================================
  # UNFREE PACKAGES
  # ============================================================

  nixpkgs.config.allowUnfree = true;


  # ============================================================
  # FONTS
  # ============================================================

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
  ];


  # ============================================================
  # GAMING
  # ============================================================

  programs.steam.enable = true;
  programs.gamemode.enable = true;


  # ============================================================
  # SYSTEM PACKAGES
  # ============================================================

  environment.systemPackages = with pkgs; [

    # ----------------------------------------------------------
    # NOCTALIA
    # ----------------------------------------------------------
    networkmanagerapplet
    noctalia-shell


    # ----------------------------------------------------------
    # NETWORK
    # ----------------------------------------------------------

    networkmanagerapplet
    # ----------------------------------------------------------
    # GAMING
    # ----------------------------------------------------------

    mangohud
    goverlay
    protonup-qt
    lutris
    heroic
    bottles


    # ----------------------------------------------------------
    # MEDIA / DESKTOP
    # ----------------------------------------------------------

    vesktop
    obsidian
    vlc
    mpv
    gimp
    libreoffice
    keepassxc


    # ----------------------------------------------------------
    # SHELL
    # ----------------------------------------------------------

    fish
    starship
    eza
    bat
    fd
    ripgrep
    fzf
    zoxide
    direnv


    # ----------------------------------------------------------
    # SYSTEM UTILITIES
    # ----------------------------------------------------------

    htop
    btop
    nvtopPackages.full
    fastfetch
    tree
    file
    unzip
    zip
    p7zip
    wget
    curl
    git
    rsync
    jq
    yq-go


    # ----------------------------------------------------------
    # BROWSERS
    # ----------------------------------------------------------

    firefox
    chromium


    # ----------------------------------------------------------
    # KDE FILE UTILITIES
    # ----------------------------------------------------------

    kdePackages.dolphin
    kdePackages.ark
    trash-cli


    # ----------------------------------------------------------
    # DEVELOPMENT
    # ----------------------------------------------------------

    gcc
    clang
    cmake
    gnumake

    python3
    nodejs

    cargo
    rustc

    docker-compose


    # ----------------------------------------------------------
    # EDITORS
    # ----------------------------------------------------------

    vim
    neovim
    nano


    # ----------------------------------------------------------
    # TERMINALS
    # ----------------------------------------------------------

    kitty
    foot


    # ----------------------------------------------------------
    # WAYLAND
    # ----------------------------------------------------------

    wl-clipboard


    # ----------------------------------------------------------
    # FILE MANAGERS
    # ----------------------------------------------------------

    yazi
  ];


  # ============================================================
  # REMOVABLE DRIVES / FILE MANAGERS
  # ============================================================

  services.gvfs.enable = true;
  services.udisks2.enable = true;


  # ============================================================
  # POLKIT
  # ============================================================

  security.polkit.enable = true;

  systemd.user.services.polkit-kde-authentication-agent-1 = {
    description = "polkit-kde-authentication-agent-1";

    wantedBy = [ "graphical-session.target" ];
    wants = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];

    serviceConfig = {
      Type = "simple";
      ExecStart =
        "${pkgs.kdePackages.polkit-kde-agent-1}/libexec/polkit-kde-authentication-agent-1";
      Restart = "on-failure";
    };
  };


  # ============================================================
  # XDG DESKTOP PORTALS
  # ============================================================

  xdg.portal = {
    enable = true;

    extraPortals = [
      pkgs.xdg-desktop-portal-gnome
      pkgs.xdg-desktop-portal-gtk
    ];

    config.common.default = "*";
  };


  # ============================================================
  # STATE VERSION
  # ============================================================
home-manager = {
  useGlobalPkgs = true;
  useUserPackages = true;

  users.roeduck = {
    home.stateVersion = "26.05";
 
    # imports = [  
    #   ./home/niri.nix
    # ];
  };
};


system.stateVersion = "26.05";

# In configuration.nix or home-manager.nix
environment.sessionVariables = {
  GDK_SCALE = "1";
  GDK_DPI_SCALE = "1";
};

}


