args@{ pkgs, ... }:

{
  # packages hyprland config uses
  environment.systemPackages = with args.pkgs; [
    satty
    grim
    playerctl
  ];

  programs.hyprland = {
    enable = true;
    package = args.inputs.hyprland.packages.${args.pkgs.stdenv.hostPlatform.system}.hyprland;
    portalPackage = args.inputs.hyprland.packages.${args.pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
  };

  xdg.portal = {
    enable = true;
    extraPortals = with args.pkgs; [
      xdg-desktop-portal-termfilechooser
      # xdg-desktop-portal-gtk
    ];
    config.common = {
      "org.freedesktop.impl.portal.FileChooser" = "termfilechooser";
      "org.freedesktop.impl.portal.ScreenCast" = "hyprland";
      default = [ "hyprland" "gtk" ];
    };
  };
  

  home-manager.users.mochie =
    { config, ... }:
    {
      xdg.configFile."hypr" = {
        source = config.lib.file.mkOutOfStoreSymlink /home/mochie/nixConfig/hyprland/main;
        recursive = true;
      };
      xdg.configFile."hypr-host/host.lua".source =
        config.lib.file.mkOutOfStoreSymlink /home/mochie/nixConfig/hyprland/${args.host}.lua;
    };

  services.displayManager.ly.enable = true;

  programs.dux-shell = {
    enable = true;
  };
}
