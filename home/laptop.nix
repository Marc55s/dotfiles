{config, pkgs, pkgs-unstable, inputs,  ... }: {

    home.packages = with pkgs; [
        hyprshot
        remnote
        btop
        nemo
        thunderbird
        systemctl-tui
        wakafetch
        teamtype
        zotero
        oculante
        nomacs
        wl-mirror
    ];

    imports = [
        ./common.nix
        ./niri/niri.nix
        ./programs/kubernetes.nix
        ./programs/vscode.nix
        ./programs/rofi/rofi.nix
        ./programs/yazi.nix
        ./programs/presenterm.nix
        ./services/udiskie.nix
    ];


    home.shellAliases = {
        nrs = "sudo nixos-rebuild switch --flake /home/marc/dotfiles#laptop";
        nrt = "sudo nixos-rebuild test --flake /home/marc/dotfiles#laptop";
        aoc = "cd ~/dev/adventofcode/Python/2024 && nix develop";
    };


    home.username = "marc";
    home.homeDirectory = "/home/marc";

    programs.home-manager.enable = true;

    programs.bash.enable = true;
    home.stateVersion = "24.05";

    programs.gh.enable = true;


    home.pointerCursor = {
        package = pkgs.bibata-cursors;
        name = "Bibata-Modern-Classic";
        size = 24;
        gtk.enable = true;
        x11.enable = true;
    };

    gtk = {
        enable = true;
        theme = {
            package = pkgs.gnome-themes-extra;
            name = "Adwaita-dark";
        };
        iconTheme = {
            package = pkgs.adwaita-icon-theme;
            name = "Adwaita";
        };

        gtk3.extraConfig = {
            gtk-application-prefer-dark-theme = 1;
        };
        gtk4.extraConfig = {
            gtk-application-prefer-dark-theme = 1;
        };
    };
}
