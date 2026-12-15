{ config, lib, pkgs, hostName, ... }:

{
  options.ctf.enable = lib.mkEnableOption "ctf tools";

  config = lib.mkIf config.ctf.enable {
    home.packages = with pkgs;
      [ zap nmap gobuster hashcat ]
      ++ lib.optionals (hostName == "laptop") [
        aircrack-ng
        hcxdumptool
        reaverwps-t6x
      ];
  };
}
