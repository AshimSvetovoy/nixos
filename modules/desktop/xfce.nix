# xfce.nix
  { config, pkgs, inputs, ... }:

{
  services.xserver = {
  enable = true;
  displayManager.lightdm.enable = true;
  desktopManager = {
    xterm.enable = false;
    xfce.enable = true;
  }; };
environment.systemPackages = with pkgs; [
    xfce4-xkb-plugin
    xfce4-whiskermenu-plugin
    xfce4-systemload-plugin
    dracula-theme
    papirus-icon-theme
];

}
