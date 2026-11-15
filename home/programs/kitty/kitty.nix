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
      active_tab_foreground = "#1e2127";
      active_border_color = "#d4af37";
      selection_background = "#d4af37";
      selection_foreground = "#1e2127";
    };

    themeFile = "OneHalfDark";

    extraConfig = ''
      modify_font cell_height 95%
      modify_font cell_width 100%
    '';
  };

  home.packages = with pkgs; [
    nerd-fonts.iosevka-term
  ];
}
