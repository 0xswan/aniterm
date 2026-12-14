{
  description = "Experimental AniTerm Zsh adapter";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  inputs.upstream = {
    url = "github:debarjunthakur/aniterm/0446b8383fd175d218ee6962cfad143610944de4";
    flake = false;
  };
  outputs = { self, nixpkgs, upstream }: let
    systems = [ "x86_64-linux" "aarch64-linux" ];
    each = nixpkgs.lib.genAttrs systems;
  in {
    packages = each (system: let pkgs = import nixpkgs { inherit system; }; in {
      default = pkgs.buildGoModule {
        pname = "aniterm-zsh";
        version = "1.1.1-dev";
        src = upstream;
        vendorHash = null;
        subPackages = [ "cmd/aniterm" ];
        postInstall = ''
          install -Dm644 ${./shell/zsh/aniterm.zsh} "$out/share/aniterm/aniterm.zsh"
        '';
        meta.license = pkgs.lib.licenses.mit;
      };
    });
    homeManagerModules.default = import ./nix/home-manager.nix self;
  };
}
