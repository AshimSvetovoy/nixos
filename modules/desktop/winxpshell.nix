{ config, pkgs, inputs, ... }:
{
services.win4wine = {
  enable = true;
  user = "misha";
  media = "/home/misha/win4wine-nixos/WindowsXP.iso";
  theme = "luna"; # or "classic"
  jobs = 2;
};

}
