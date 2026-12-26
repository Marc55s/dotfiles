{ config, hostName, pkgs, ... }:

let
  isLaptop = hostName == "laptop";
  fontSize = if isLaptop then 14.5 else 15.5;
in {
  programs.kitty = {
    enable = true;

    settings = {
      font_family = "IosevkaTerm Nerd Font";
      font_size = fontSize;

      bold_font = "auto";
      italic_font = "auto";
      bold_italic_font = "auto";

      confirm_os_window_close = 0;
      background_opacity = 1;
      enable_audio_bell = "no";

      disable_ligatures = "always";
      cursor = "#d4af37";
      url_color = "#d4af37";
      active_tab_background = "#d4af37";
      active_border_color = "#d4af37";
      selection_background = "#d4af37";
      background = "#101010";   # soft black
      foreground = "#c8c8c8";   # dimmed white
      color0 = "#1c1c1c";  color8  = "#5c5c5c";
      color1 = "#e06c75";  color9  = "#ea858d";
      color2 = "#8fbf7f";  color10 = "#a5d196";
      color3 = "#e5c07b";  color11 = "#efd093";
      color4 = "#d4af37";  color12 = "#e6c34a";
      color5 = "#eb9f7a";  color13 = "#f4b393";
      color6 = "#70c0ba";  color14 = "#8ad1cb";
      active_tab_foreground = "#101010";
      selection_foreground = "#101010";
    };


    themeFile = "Vesper";

    extraConfig = ''
      modify_font cell_height 95%
      modify_font cell_width 100%
    '';
  };

  home.packages = with pkgs; [
    nerd-fonts.iosevka-term
  ];
}
