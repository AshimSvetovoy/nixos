# i3wm.nix
{ config, pkgs, inputs, ... }:
{
  services.xserver = {
    enable = true;
    windowManager.i3 = {
      enable = true;
      extraPackages = with pkgs; [
        i3status
        rofi
        i3lock
      ];
    };
  };

  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
  };

  services.displayManager.ly.enable = true;
  services.xserver.desktopManager.xterm.enable = false;
  services.xserver.excludePackages = [ pkgs.xterm ];
  services.tumbler.enable = true;
  services.gvfs.enable = true;
  environment.systemPackages = with pkgs; [
    thunar
    engrampa
    alacritty
    picom
    papirus-icon-theme
    nwg-look
    xdg-utils
    xdg-desktop-portal
    xdg-desktop-portal-gtk
    feh
    xclip
    ristretto
	dracula-theme
    wl-clipboard
    wayland-utils
    bibata-cursors
    fuzzel
    swaybg
    mako
  ];
  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gnome
      pkgs.xdg-desktop-portal-gtk
    ];
  };
}
