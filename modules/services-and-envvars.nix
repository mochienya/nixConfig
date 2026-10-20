args@{ pkgs, ... }:

{
  environment.sessionVariables = {
    NIXOS_OZONE_WL = 1;
    SSH_ASKPASS_REQUIRE = "prefer";
  };

  programs.ssh.startAgent = true;
  programs.ssh.enableAskPassword = true;

  programs.fish.enable = true;

  # WHY does home manager not have direnvcExtra?? i hate you
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    loadInNixShell = true;
    silent = true;
    settings.whitelist.prefix = [ "~/proj/" ];
    direnvrcExtra = ''
      : "''${XDG_CACHE_HOME:="''${HOME}/.cache"}"
      declare -A direnv_layout_dirs
      direnv_layout_dir() {
          local hash path
          echo "''${direnv_layout_dirs[$PWD]:=$(
              hash="$(sha1sum - <<< "$PWD" | head -c40)"
              path="''${PWD//[^a-zA-Z0-9]/-}"
              echo "''${XDG_CACHE_HOME}/direnv/layouts/''${hash}''${path}"
          )}"
      }
    '';
  };

  home-manager.users.mochie = hmArgs@{ pkgs, ... }: {
    home.sessionVariables.XCOMPOSEFILE = "${hmArgs.config.home.homeDirectory}/.XCompose";   
    home.file.".XCompose".text = ''
      include "%L"

      <Multi_key> <a> <e> : "æ"
      <Multi_key> <A> <E> : "Æ"
      <Multi_key> <o> <e> : "ø"
      <Multi_key> <O> <E> : "Ø"
      <Multi_key> <a> <a> : "å"
      <Multi_key> <A> <A> : "Å"
    '';
  };

  services.keyd = {
    enable = true;
    keyboards.default = {
      ids = [
        "*"
        # fixes keyd fucking up my mouse sensitivity sometimes
        "-046d:40b8"
        "-046d:c0a0"
      ];
      settings.main = {
        capslock = "escape";
        escape = "capslock";
      };
    };
  };
}
