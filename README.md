# AniTerm Linux adapter

Experimental Zsh integration for [AniTerm](https://github.com/debarjunthakur/aniterm) by debarjunthakur (MIT). The upstream engine is pinned as a separate flake input; this is not a Git-history fork.

## Test locally

```sh
git clone https://github.com/0xswan/aniterm.git
cd aniterm
nix build
./result/bin/aniterm preview
nix shell .# nixpkgs#zsh -c zsh -f
```

Inside the disposable Zsh session:

```zsh
autoload -Uz compinit && compinit
source ./result/share/aniterm/aniterm.zsh
```

Exit to disable the adapter. Do not run the upstream Windows installer. See [validation checklist](docs/testing.md). Build and interactive compatibility are not yet verified.

## Home Manager

Import `inputs.aniterm.homeManagerModules.default` in your Home Manager configuration, then set `programs.aniterm.enable = true;`. Keep disabled until validation passes. Upstream Windows GPU effects are not supported by this adapter.
