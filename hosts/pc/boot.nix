{ pkgs, config, ... }: {
  # boot.kernelPackages = pkgs.linuxPackages_latest;

  boot.kernelParams = [
    "amdgpu.runpm=0"
    "amdgpu.gpu_recovery=1"
    "amd_pstate=active"
  ];

  boot.loader = {
    systemd-boot.enable = false;
    efi.canTouchEfiVariables = false;

    grub = {
      enable = true;
      efiSupport = true;
      device = "nodev"; # required for UEFI systems
      efiInstallAsRemovable = true;
    };
  };
}
