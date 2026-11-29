args@{ pkgs, ...}:

{
  # not too fond of green gpu
  hardware.graphics = {
    enable = true;
    package = args.inputs.hyprland.inputs.nixpkgs.legacyPackages.${args.pkgs.stdenv.hostPlatform.system}.mesa;
  };
  services.xserver.videoDrivers = [
    "nvidia"
    "modesetting"
  ];
  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = true;
    powerManagement.finegrained = false;
    package = args.config.boot.kernelPackages.nvidiaPackages.legacy_580;
    open = false;
  };
}
