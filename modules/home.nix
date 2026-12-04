{ config, pkgs, ... }:

{
    home.stateVersion = "26.05";
    # Config files
    xdg.configFile."sway/config".source = ../config/sway/swayconf;
    xdg.configFile."sway/swayzen.sh".source = ../config/sway/swayzen.sh;
    xdg.configFile."sway/swayzen.sh".executable = true;
    xdg.configFile."ghostty/config".source = ../config/ghostty/ghosttyconf;
    xdg.configFile."ghostty/themes/skull".source = ../config/ghostty/skull;
    xdg.configFile."fuzzel/fuzzel.ini".source = ../config/fuzzelconf;
    xdg.configFile."waybar".source = ../config/waybarconf;
    xdg.configFile."flameshot/flameshot.ini".source = ../config/flameshotconf;
    xdg.configFile."mako/config".source = ../config/makoconf;
    xdg.configFile."kdeglobals".source = ../config/kdeglobalsconf;
    xdg.configFile."copyq/copyq.conf".source = ../config/copyqconf;
    xdg.configFile."vlc/vlcrc".source = ../config/vlcconf;
    xdg.configFile."wleave".source = ../config/wleaveconf;
    xdg.configFile."networkmanager-dmenu/config.ini".source = ../config/networkmanagerconf;
    xdg.configFile."gtk-4.0/settings.ini".source = ../config/gtkconf;
    xdg.configFile."gtk-3.0/settings.ini".source = ../config/gtkconf;

    # Cursor
    home.pointerCursor = {
      enable = true;
      name = "phinger-cursors-dark";
      package = pkgs.phinger-cursors;
      size = 45;
      gtk.enable = true;
    };

    # Custom desktop entry
    xdg.desktopEntries = {
      "Private Lirewolf" = {
        categories = [
          "WebBrowser"
        ];
        exec = "librewolf --private-window";
        genericName = "Web Browser";
        mimeType = [
          "text/html"
          "text/xml"
        ];
        name = "Private Librewolf";
        terminal = false;
      };
    };
}
