# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running 'nixos-help').

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.configurationLimit = 5;

nix.gc.automatic = true;
nix.gc.dates = "weekly";
nix.gc.options = "--delete-older-than 30d";

  #boot.kernelPackages = pkgs.linuxPackages_latest;
  # boot.kernelPackages = pkgs.linuxPackages_6_12;

  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Madrid";

  # Select internationalisation properties.
  i18n.defaultLocale = "es_ES.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "es_ES.UTF-8";
    LC_IDENTIFICATION = "es_ES.UTF-8";
    LC_MEASUREMENT = "es_ES.UTF-8";
    LC_MONETARY = "es_ES.UTF-8";
    LC_NAME = "es_ES.UTF-8";
    LC_NUMERIC = "es_ES.UTF-8";
    LC_PAPER = "es_ES.UTF-8";
    LC_TELEPHONE = "es_ES.UTF-8";
    LC_TIME = "es_ES.UTF-8";
  };

  # Enable the X11 windowing system.
  # You can disable this if you're only using the Wayland session.
  services.xserver.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];

  # Enable the KDE Plasma Desktop Environment.
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

 services.displayManager = {

  defaultSession = "plasma"; # usa Wayland por defecto
};



programs.hyprland = {
  enable = true;
  xwayland.enable = true; # permite apps X11 como Steam, Discord, etc.
};




  # Configure keymap in X11
services.xserver.xkb = {
    # Teclado US con soporte de acentos y caracteres especiales
    layout = "us";
    variant = "intl";

    # Tecla Compose = AltGr (Right Alt)
    # Desde ahí podrás hacer combinaciones para ·, ç, etc.
    options = "compose:ralt";
};
# hardware.graphics.enable = true;

hardware.nvidia = {
  modesetting.enable = true;
  nvidiaSettings = true;
  open = true; # driver propietario (mejor compatibilidad)
  package = config.boot.kernelPackages.nvidiaPackages.production;
  nvidiaPersistenced = true;
};

hardware.graphics = {
  enable = true;
  enable32Bit = true;
};



environment.sessionVariables = {
    XKB_DEFAULT_LAYOUT = "us";
  XKB_DEFAULT_VARIANT = "intl";
  XKB_DEFAULT_OPTIONS = "compose:ralt";

};
  hardware.enableAllFirmware = true;
  hardware.bluetooth.enable = true;
  services.blueman.enable = true;


  # Configure console keymap
  console.keyMap = "en";

  # Enable CUPS to print documents.
services.printing = {
  enable = true;
   drivers = with pkgs; [
    hplip
    cups-filters
    ghostscript
    foomatic-filters
    gutenprint
  ];
};

services.avahi = {
  enable = true;
  nssmdns = true;
   openFirewall = true;
};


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



  # Define a user account. Don't forget to set a password with 'passwd'.
  users.users.angel = {
    isNormalUser = true;
    description = "angel";
      shell = pkgs.zsh;
    extraGroups = [ "networkmanager" "wheel" "lp" ];
    packages = with pkgs; [
      kdePackages.kate
       mesa-demos      # glxinfo / glxgears
  pciutils        # lspci
  usbutils        # lsusb
    #  thunderbird
    google-chrome
    ];
  };

  # Enable automatic login for the user.
  services.displayManager.autoLogin.enable = false;
  # services.displayManager.autoLogin.user = "angel";

 
  # Install firefox.
  programs.firefox.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;
    nix = {
    settings = {

      experimental-features = [ "nix-command" "flakes" ];

  };
    };
  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    vulkan-tools        # vulkaninfo
  vulkan-loader
  nvidia-vaapi-driver # VAAPI compatible con NVIDIA
  libva
  libvdpau
  libvdpau-va-gl
  mesa-demos          # glxinfo / glxgears
  brave
  chromium
  waypaper
   hyprpaper   # fondo de pantalla
  hyprlock    # lockscreen
  hypridle    # idle/sleep handling
swaynotificationcenter
  # Wayland tools
  wl-clipboard     # copiar/pegar
  wlr-randr        # gestionar monitores
  grim slurp       # capturas de pantalla
  wl-gammactl      # brillo color
  waybar           # barra superior
  wofi             # launcher de apps
  rofi    # alternativa a wofi
fastfetch
  # Utilidades
  kitty            # terminal
  brightnessctl
  git
  btop
  cava
  hypr
 themechanger
  libsForQt5.qt5ct
  qt6Packages.qt6ct
  swappy
  wallust
  wlogout
  vscode
  waydroid
  #vscode.fhs
  unzip
  nwg-look
  imagemagick
   wasistlos
   pavucontrol
   polkit_gnome
   mako
   swww
    swaylock-effects
  gnutar
  nodejs_20
  mpv
  jq
  wezterm
   ledger-live-desktop
    appimage-run
    snapper
    glances
    
  
  bc
  libnotify
  #  vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
  #  wget
  ];
 boot.blacklistedKernelModules = [ "nouveau" "amdgpu" "radeon" ];

    services = {
    udev.packages = with pkgs; [
      ledger-udev-rules

      # potentially even more if you need them
    ];
  };
xdg.portal = {
  enable = true;
  config.common.default = "hyprland";
  extraPortals = [
    pkgs.xdg-desktop-portal-hyprland
    pkgs.kdePackages.xdg-desktop-portal-kde
  ];
};

 security.pam.services.login.kwallet.enable = true;
security.pam.services.sddm.kwallet.enable = true;

 fonts.packages = with pkgs; [

    noto-fonts
    fira-code
  noto-fonts-cjk-sans
    jetbrains-mono
    font-awesome
   #(nerdfonts.override { fonts = [ "JetBrainsMono" ]; })
    #pkgs.nerd-fonts.JetBrains-Mono
    nerd-fonts.jetbrains-mono
  ];

    programs = {
        thunar.enable = true;
    thunar.plugins = with pkgs.xfce; [
      exo
      mousepad
      thunar-archive-plugin
      thunar-volman
      tumbler
    ];

    zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestions.enable = true;
      syntaxHighlighting.enable = true;
      promptInit = "source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme";
      ohMyZsh = {
        enable = true;
        plugins = [ "git"   ];
        theme = "robbyrussell";
      };

    };
     };

# raíz en @
fileSystems."/" = {
  device = "/dev/disk/by-uuid/1cc96463-3e86-4072-8d33-a5fecf439a9a";
  fsType = "btrfs";
  options = [ "subvol=@" "compress=zstd" "noatime" "space_cache=v2"   ];
};

# /home en @home
fileSystems."/home" = {
  device = "/dev/disk/by-uuid/1cc96463-3e86-4072-8d33-a5fecf439a9a";
  fsType = "btrfs";
  options = [ "subvol=@home" "compress=zstd" "noatime"   ];
};

# opcional: proyectos en subvol separado
fileSystems."/home/angel/proyectos" = {
  device = "/dev/disk/by-uuid/1cc96463-3e86-4072-8d33-a5fecf439a9a";
  fsType = "btrfs";
  options = [ "subvol=@proyectos" "compress=zstd" "noatime" ];
};

# Configuración de Snapper para /home
# Configuración de Snapper para /home
services.snapper = {
  # Activa los timers de systemd que hacen las copias automáticas
  snapshotInterval = "hourly";  # lanza snapper-timeline cada hora
  cleanupInterval  = "1d";      # lanza snapper-cleanup una vez al día

  configs = {
    root = {
      # Snapshots de la raíz (@ montado en /)
      SUBVOLUME        = "/";
      ALLOW_USERS      = [ "angel" ];  # para poder hacer `snapper list` sin sudo
      TIMELINE_CREATE  = true;
      TIMELINE_CLEANUP = true;

      # Límites de timeline (ajusta a tu gusto)
      TIMELINE_LIMIT_HOURLY  = "4";
      TIMELINE_LIMIT_DAILY   = "7";
      TIMELINE_LIMIT_WEEKLY  = "0";
      TIMELINE_LIMIT_MONTHLY = "0";
      TIMELINE_LIMIT_YEARLY  = "0";
    };
  };
};


fileSystems."/.snapshots" = {
  device = "/dev/disk/by-uuid/1cc96463-3e86-4072-8d33-a5fecf439a9a";
  fsType = "btrfs";
  options = [ "subvol=@/.snapshots" "compress=zstd" "noatime" ];
};

  # Configuración de ZramSwap
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 25;   # ~16 GB efectivos; ajusta 10–25%

  };

  swapDevices = [ ];


  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It's perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.05"; # Did you read the comment?

  hardware.ledger.enable = true;

  # NVIDIA Container Toolkit para Stable Diffusion
  hardware.nvidia-container-toolkit.enable = true;
  
  virtualisation.podman = {
    enable = true;
    enableNvidia = true;
  };
  virtualisation.waydroid.enable = true;
  nix.settings = {
  max-jobs = 3;
  cores = 3;
};
}
