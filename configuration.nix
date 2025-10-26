# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page and in the NixOS manual (accessible by running ‘nixos-help’).
{ config, pkgs, lib, ... }:
let
   home-manager = builtins.fetchTarball "https://github.com/nix-community/home-manager/archive/release-25.05.tar.gz";
in
{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ./packages.nix
      ./fonts.nix
      (import "${home-manager}/nixos")
    ];

    home-manager.useUserPackages = true ;
    home-manager.useGlobalPkgs = true;
    home-manager.backupFileExtension = "hm-bak";
    home-manager.users.monica = import /home/monica/Yuzu-Dots/home.nix ;
    system.stateVersion = "25.05";
    environment.sessionVariables = {
    ELECTRON_OZONE_PLATFORM_HINT = "wayland";
    NIXOS_OZONE_WL = "1";  # Enables Wayland for all Electron/Chromium apps
  };
  #FLAKES
    nix.settings.experimental-features = [ "nix-command" "flakes" ];



  programs.steam = {
    enable = true;
    gamescopeSession.enable = true ;
    remotePlay.openFirewall = true; # Optional: for Steam Remote Play
    dedicatedServer.openFirewall = true; # Optional: for Source Dedicated Server
  };



  # Enable virtualization
  virtualisation.libvirtd = {
    enable = true;
    qemu = {
      package = pkgs.qemu_kvm;
      runAsRoot = true;
      swtpm.enable = true;
      ovmf = {
        enable = true;
        packages = [ pkgs.OVMFFull.fd ];
      };
    };
  };
 
 # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;
  #SHELL ZSH
  programs.zsh.enable = true ;
  environment.shells = with pkgs; [zsh] ;
  users.defaultUserShell = pkgs.zsh;
  networking.hostName = "nixchanclanker"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Asia/Bangkok";

# Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  # NEW: Define all locales to be built (en, ja, th)
  # This is the correct fix for the "unsupported locales" error
  i18n.supportedLocales = [
    "en_US.UTF-8/UTF-8"
    "ja_JP.UTF-8/UTF-8"
    "th_TH.UTF-8/UTF-8"
  ];

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "th_TH.UTF-8";
    LC_IDENTIFICATION = "th_TH.UTF-8";
    LC_MEASUREMENT = "th_TH.UTF-8";
    LC_MONETARY = "th_TH.UTF-8";
    LC_NAME = "th_TH.UTF-8";
    LC_NUMERIC = "th_TH.UTF-8";
    LC_PAPER = "th_TH.UTF-8";
    LC_TELEPHONE = "th_TH.UTF-8";
    LC_TIME = "th_TH.UTF-8";
  };
  # Enable the X11 windowing system.
  services.xserver.enable = true;
  # Enable the GNOME Desktop Environment.
  services.xserver.displayManager.gdm.enable = true;
  services.xserver.desktopManager.gnome.enable = true;
  
  # NEW: Tell Xserver to use your AMD driver
  services.xserver.videoDrivers = [ "amdgpu" ];

  #NIRI
  programs.niri.enable = true;
  #NIRI-WALLPAPER 
  #Configure keymap in X11
  services.xserver.xkb = {
    layout = "us,th";
    options = "grp:alt_shift_toggle";
  };

  services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # NEW: Enable 3D graphics drivers (OpenGL) for your AMD GPU
  # This is crucial for games and Wine/Lutris
  hardware.opengl = {
    enable = true;
    driSupport32Bit = true; # For 32-bit Wine games
  };

  # NEW: Enable Vulkan support for your AMD GPU

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.monica = {
    isNormalUser = true;
    description = "monica";
    extraGroups = [ "networkmanager" "wheel" "libvirtd" ];
    packages = with pkgs; [
    ];
  };
#fonts
 fonts.packages = with pkgs; [
  noto-fonts-cjk-sans
  noto-fonts-emoji
  noto-fonts-cjk-serif
  liberation_ttf
  fira-code
  fira-code-symbols
  mplus-outline-fonts.githubRelease
  dina-font
  proggyfonts
];

  # Install firefox.
  programs.firefox.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
 environment.systemPackages = with pkgs; [
  foot
  neovim
  vim
  git
  
  # NEW: Add Lutris and the graphics test tools
  lutris
  vulkan-tools
  glxinfo
 ];
  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:
  #Enable the OpenSSH daemon.
  services.openssh.enable = true;

  # NEW: Enable flatpak to fix the error in your log
  services.flatpak.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  
}
