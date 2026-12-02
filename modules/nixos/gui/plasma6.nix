{ pkgs, ... }:
{
  services = {
    displayManager.sddm.enable = true;
    desktopManager.plasma6.enable = true;
    flatpak.enable = true; #temporary for discord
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
    rofi
    kitty
    nix-output-monitor
    gamescope
    protonup-ng
    vlc
    qbittorrent-enhanced
    lact
    appimage-run
    starsector
    quakespasm
    #vcv-rack
  ];

  systemd.packages = with pkgs; [ lact ];
  systemd.services.lactd.wantedBy = ["multi-user.target"];
  services.dbus.implementation = "dbus";
}
