self: { config, lib, pkgs, ... }:
let cfg = config.programs.aniterm;
    package = self.packages.${pkgs.stdenv.hostPlatform.system}.default;
in {
  options.programs.aniterm = {
    enable = lib.mkEnableOption "experimental AniTerm Zsh animations";
    enableZshIntegration = lib.mkOption {
      type = lib.types.bool;
      default = true;
    };
  };
  config = lib.mkIf cfg.enable {
    home.packages = [ package ];
    programs.zsh.initContent = lib.mkIf cfg.enableZshIntegration (lib.mkOrder 1500 ''
      source ${package}/share/aniterm/aniterm.zsh
    '');
  };
}
