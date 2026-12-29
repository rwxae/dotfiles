{ pkgs, ... }:

{
  programs.hyprland = {
    enable = true;
    withUWSM = true;
  };

  xdg.portal = {
    extraPortals = with pkgs; [ luciole ];
    config.common = {
      "org.freedesktop.impl.portal.FileChooser" = [ "luciole" ];
    };
  };
}
