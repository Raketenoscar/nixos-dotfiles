{ config, pkgs, ... }:

{
# User Preferences
  networking.hostName = "nixos";
  users.users.oscar = {
    isNormalUser = true;
    extraGroups = [ "wheel" "libvirtd" "networkmanager"];
    shell = pkgs.zsh;
  };
  programs.zsh.enable = true;
  time.timeZone = "Europe/Berlin";
  i18n.defaultLocale = "en_US.UTF-8";

# Internet
  networking.networkmanager.enable = true;

# Sound
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

# Virtualization
  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;

# Dark Mode 
qt = {
  enable = true;
  style = "adwaita-dark";
};
}
