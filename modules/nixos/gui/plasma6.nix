{ pkgs, ... }:
{
  services = {
    displayManager.sddm.enable = true;
    desktopManager.plasma6.enable = true;
    dbus.implementation = "dbus";
    flatpak.enable = true; #temporary for discord
  };
  
  systemd = {
    packages = with pkgs; [ lact ];
    services.lactd.wantedBy = ["multi-user.target"];
  };

  environment.systemPackages = with pkgs; [
#    (discord.override {
#      # withOpenASAR = true; # can do this here too
#      withVencord = true;
#    })
    #vesktop
    discord
    element-desktop
    steam
    kitty
    nix-output-monitor
    protonup-ng
    vlc
    qbittorrent-enhanced
    lact
    appimage-run
    starsector
    quakespasm
    #vcv-rack
  ];
}
