# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  nixpkgs.config.allowUnfree = true;

  # Enable flakes
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Use the GRUB 2 boot loader.
  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/sdc";
  boot.loader.grub.useOSProber = true;
  boot.kernelParams = [ "video=DVI-I-1:1600x900@60" ];
  
  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "nix"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.

  time.timeZone = "America/Sao_Paulo";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "pt_BR.UTF-8";
    LC_IDENTIFICATION = "pt_BR.UTF-8";
    LC_MEASUREMENT = "pt_BR.UTF-8";
    LC_MONETARY = "pt_BR.UTF-8";
    LC_NAME = "pt_BR.UTF-8";
    LC_NUMERIC = "pt_BR.UTF-8";
    LC_PAPER = "pt_BR.UTF-8";
    LC_TELEPHONE = "pt_BR.UTF-8";
    LC_TIME = "pt_BR.UTF-8";
  };

  # Configure console keymap
  console.keyMap = "br-abnt2";

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."cry" = {
    isNormalUser = true;
    description = "cry";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [];
  };

  home-manager.users."cry" = import ./modules/home.nix;
  home-manager.backupFileExtension = "backup";

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
   environment.systemPackages = with pkgs; [
     ghostty
     vim-full
     wget
     wl-clipboard
     mako
     fuzzel
     librewolf
     waybar
     polybar
     firefox
     adw-gtk3
     papirus-icon-theme
     kdePackages.kdeconnect-kde
     kdePackages.breeze
     kdePackages.breeze-icons
     kdePackages.qt6ct
     kdePackages.plasma-integration
     kdePackages.dolphin
     kdePackages.kcalc
     kdePackages.qt5compat
     vlc
     eog
     udiskie
     microfetch
     flameshot
     discord
     xed-editor
     phinger-cursors
     copyq
     neovim
     kdePackages.kservice
     kdePackages.plasma-workspace
     wleave
     awww
     networkmanager_dmenu
     pavucontrol
     wlr-randr
     git
     gh
     obs-studio
   ];

  programs.kdeconnect.enable = true;

  qt = {
    enable = true;
    platformTheme = "kde";
    style = "breeze";
  };

  services.xserver.excludePackages = [ pkgs.xterm ];
  programs.sway.extraPackages = pkgs.lib.mkForce [
    pkgs.swaylock
    pkgs.swayidle
    pkgs.wl-clipboard
    pkgs.grim
    pkgs.slurp
  ];

  # Fonts 
  fonts.packages = with pkgs; [
     nerd-fonts.jetbrains-mono
     jetbrains-mono
  ];

  # Window manager
  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
  };

  # Display manager
  services.xserver.enable = true;
  services.displayManager.ly.enable = true;
 
  console.colors = [
    "000000" "4a3220" "00aa00" "5a3d25"
    "0000aa" "aa00aa" "00aaaa" "aaaaaa"
    "555555" "805b32" "55ff55" "805b32"
    "5555ff" "ff55ff" "55ffff" "ffffff"
  ];  

  services.displayManager.ly.settings = {
    animation = "colormix";
    colormix_col1 = "0x20000000";
    colormix_col2 = "0x00805B32";
    colormix_col3 = "0x20000000";
  };

  # Usb mounting
  services.udisks2.enable = true;
  services.gvfs.enable = true;
 
  # Dark theme for gnome and kde
  programs.dconf.enable = true;
  programs.dconf.profiles.user.databases = [
    {
      settings."org/gnome/desktop/interface" = {
        gtk-theme = "adw-gtk3-dark";
        icon-theme = "Papirus-Dark";
      };
    }
    {
      settings."org/gnome/desktop/interface" = {
        color-scheme = "prefer-dark";
      };
    }
  ];

  environment.etc."xdg/menus/applications.menu".source = "${pkgs.kdePackages.plasma-workspace}/etc/xdg/menus/plasma-applications.menu";

  xdg.mime.defaultApplications = {
    "image/*" = "eog.desktop";
    "video/*" = "vlc.desktop";
  };

  # Flatpak support
  services.flatpak.enable = true;
  xdg.portal = {
    enable = true;
    wlr.enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.05"; # Did you read the comment?

}
