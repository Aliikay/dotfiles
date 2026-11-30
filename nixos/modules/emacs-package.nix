{
  lib,
  pkgs,
  pkgs-unstable,
  inputs,
  useDefaultConfig ? true,
  ...
}: let
  emacsWithPackagesFromUsePackage = import "${inputs.emacs-overlay}/elisp.nix" {
    pkgs = pkgs-unstable;
  };
in (emacsWithPackagesFromUsePackage {
  # Your Emacs config file. Org mode babel files are also
  # supported.
  # NB: Config files cannot contain unicode characters, since
  #     they're being parsed in nix, which lacks unicode
  #     support.
  # config = ./emacs.org;
  config = ../../home-folders/alikay/emacs/init.el;

  # Whether to include your config as a default init file.
  # If being bool, the value of config is used.
  # Its value can also be a derivation like this if you want to do some
  # substitution:
  #   defaultInitFile = pkgs.substituteAll {
  #     name = "default.el";
  #     src = ./emacs.el;
  #     inherit (config.xdg) configHome dataHome;
  #   };
  defaultInitFile = useDefaultConfig;

  # Package is optional, defaults to pkgs.emacs
  package = pkgs-unstable.emacs-pgtk;

  # By default emacsWithPackagesFromUsePackage will only pull in
  # packages with `:ensure`, `:ensure t` or `:ensure <package name>`.
  # Setting `alwaysEnsure` to `true` emulates `use-package-always-ensure`
  # and pulls in all use-package references not explicitly disabled via
  # `:ensure nil` or `:disabled`.
  # Note that this is NOT recommended unless you've actually set
  # `use-package-always-ensure` to `t` in your config.
  alwaysEnsure = true;

  # For Org mode babel files, by default only code blocks with
  # `:tangle yes` are considered. Setting `alwaysTangle` to `true`
  # will include all code blocks missing the `:tangle` argument,
  # defaulting it to `yes`.
  # Note that this is NOT recommended unless you have something like
  # `#+PROPERTY: header-args:emacs-lisp :tangle yes` in your config,
  # which defaults `:tangle` to `yes`.
  alwaysTangle = true;

  # Optionally provide extra packages not in the configuration file.
  # This can also include extra executables to be run by Emacs (linters,
  # language servers, formatters, etc)
  extraEmacsPackages = epkgs:
    with pkgs-unstable; [
      # epkgs.cask
      # pkgs.shellcheck

      # Fonts
      # This doesn't do anything right now, I *think* it will work after 26.11 comes out
      # https://github.com/NixOS/nixpkgs/pull/563175
      nerd-fonts.space-mono

      discount # Markdown support

      # Dirvish file preview
      vips
      poppler
      poppler-utils
      ffmpegthumbnailer
      mediainfo
      imagemagick
      _7zip-zstd

      # LSP Booster
      # emacs-lsp-booster

      # LSP Servers
      nixd # nix
      typescript-language-server # JS and Typescript
      cargo # Rust
      rust-analyzer # Rust
      rustfmt # Rust
      python314Packages.python-lsp-server # Python
      python314Packages.jedi-language-server # Python
      tailwindcss-language-server # CSS
      vscode-langservers-extracted # HTML, CSS, JSON, esLint
      omnisharp-roslyn # CSharp
      bash-language-server # Bash

      # Other dependancies & libraries
      openssl.dev
      udev
      alsa-lib-with-plugins

      # Treesitter support
      (epkgs.treesit-grammars.with-grammars (
        grammars:
          with grammars; [
            tree-sitter-python
            tree-sitter-typescript
            tree-sitter-dockerfile
            tree-sitter-nix
            tree-sitter-bash
            tree-sitter-css
            tree-sitter-elisp
            tree-sitter-html
            tree-sitter-javascript
            tree-sitter-json
            tree-sitter-rust
            tree-sitter-toml
            tree-sitter-tsx
            tree-sitter-yaml
            tree-sitter-kdl
            tree-sitter-c-sharp
          ]
      ))
    ];

  # Optionally override derivations.
  #override = final: prev: {
  #  weechat = prev.melpaPackages.weechat.overrideAttrs(old: {
  #    patches = [ ./weechat-el.patch ];
  #  });
  #};
})
