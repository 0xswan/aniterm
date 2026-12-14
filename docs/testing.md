# Validation checklist

Run nix flake lock, nix build and nix flake check on Linux. Run zsh -n shell/zsh/aniterm.zsh. Test in a disposable zsh -f session with the built binary on PATH, compinit initialized, and the adapter sourced. Verify typing, deletion, completion, history, Unicode, paste, rapid input, Ctrl-C, and exact final command text. Repeat with autosuggestions, syntax highlighting, history substring search, FZF and Oh My Posh. Do not enable in the main NixOS profile until these pass.

The adapter is synchronous, with a nominal 120ms playback budget excluding process startup. GPU effects and Windows installer/theme operations are unsupported. No logging of command buffers is intended; they are passed locally to the upstream executable via stdin. The upstream source is pinned as a non-flake input, not a history-preserving fork.
