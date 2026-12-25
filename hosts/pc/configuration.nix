{ lib, config, pkgs, ... }: {
  imports = [
    ./hardware-configuration.nix
    ./gaming.nix
    ./boot.nix
    ./greeter.nix
    ./disks.nix
    ../../modules/nix-ld.nix
    ../../modules/ssh.nix
    ../../modules/wireshark.nix
    ../../modules/nix.nix
    ../../modules/local.nix
    ../../modules/tailscale.nix
    ../../modules/screen-record.nix
    ../../modules/keyd.nix
    ../../modules/webhid/module.nix
  ];

  services.webhid.enable = true;
  systemd.services.webhid-daemon.serviceConfig.User = lib.mkForce "marc";

  # Enable networking
  networking.networkmanager.enable = true;
  networking.hostName = "pc"; # Define your hostname.
  networking.interfaces.enp34s0.wakeOnLan = {
    enable = true;
    policy = [ "magic" ];
  };
  services.xserver.videoDrivers = [ "amdgpu" ];

  services.flatpak.enable = true;
  # Enable the X11 windowing system.
  # You can disable this if you're only using the Wayland session.
  services.xserver.enable = true;

  # Enable the KDE Plasma Desktop Environment.
  services.displayManager.sddm.enable = false;
  services.desktopManager.plasma6.enable = true;

  services.power-profiles-daemon.enable = true;

  # Enable CUPS to print documents.
  services.printing = {
    enable = true;
    drivers = with pkgs; [ cups-filters cups-browsed ];
  };
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  # docker
  virtualisation.docker.enable = true;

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

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.marc = {
    hashedPassword =
      "$6$KF5GV021S8V51Bfe$Rc3tnTNBwX46RNxdEORCsr64/DkVKbTIu2cS9837YEPsjJAj5EZwDUSYZ72zVOgqhZWGyvtYZ35jTDrwMhMiw1";
    isNormalUser = true;
    description = "Marc";
    extraGroups = [ "networkmanager" "wheel" "docker" "tty" "dialout" "webhid"];
    shell = pkgs.zsh;
    packages = with pkgs; [ kdePackages.kate kdePackages.skanlite thunderbird ];
  };


  programs.nix-index-database.comma.enable = true;
  programs.zsh.enable = true;

  programs.kde-pim.enable = false;

  # fix the kwin lag race condition
  environment.sessionVariables.KWIN_FORCE_SW_CURSOR = "1";
  environment.systemPackages = with pkgs; [
    wl-clipboard
    gamescope
    kdePackages.kcalc
    mangohud
  ];

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "24.11"; # Did you read the comment?
}
