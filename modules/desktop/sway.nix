# niri.nix
  { config, pkgs, inputs, ... }:
{
services.displayManager.ly.enable = true;

  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
  };

  environment.systemPackages = with pkgs; [
    wl-clipboard
    wayland-utils
    alacritty
    nwg-look
    thunar
    waybar
    fuzzel
    dracula-theme
    papirus-icon-theme
    bibata-cursors
    thunar
    ristretto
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

  # Also enable GVfs (required for Nautilus)
  services.gvfs.enable = true;

}

