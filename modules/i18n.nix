args@{ pkgs, ... }:

{
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5 = {
      waylandFrontend = true;
      addons = with pkgs; [
        fcitx5-mozc
        fcitx5-gtk
        kdePackages.fcitx5-qt
        kdePackages.fcitx5-configtool
      ];
    };
  };

  home-manager.users.mochie =
    hmArgs@{ pkgs, ... }:
    {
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
}
