{config, pkgs, pkgs-unstable, inputs,  ... }: {

    home.packages = with pkgs; [ 
        # vscode
        libva
        libvdpau
        easyeffects
        obs-studio
        gcc
        pinta
        chatterino7
        # spotify
        prismlauncher
        btop-rocm
        freecad-wayland
        todoist-electron
        showmethekey
        immich-cli
        immich-go
        sqlitebrowser
        gh
        anydesk
    ];

    imports = [
        ./common.nix
        ./programs/spicetify.nix
        ./programs/kubernetes.nix
    ];

    home.shellAliases = {
        nrs = "sudo nixos-rebuild switch --flake /home/marc/dotfiles#pc";
        nrt = "sudo nixos-rebuild test --flake /home/marc/dotfiles#pc";
        aoc = "cd ~/dev/adventofcode/Haskell/2026 && nix develop";
    };

    home.username = "marc";
    home.homeDirectory = "/home/marc";

    programs.home-manager.enable = true;

    programs.bash.enable = true;
    home.stateVersion = "24.11";
}
