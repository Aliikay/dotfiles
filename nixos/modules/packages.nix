{
  config,
  lib,
  pkgs,
  pkgs-unstable,
  #pkgs-stable,
  #pkgs-last-stable,
  inputs,
  ...
}: {
  # Overlay to force xwayland satellite to build with fixed popups
  nixpkgs.overlays = [
    (final: prev: {
      xwayland-satellite = prev.xwayland-satellite.overrideAttrs (old: rec {
        version = "0.8.1";

        src = final.fetchFromGitHub {
          owner = "Supreeeme";
          repo = "xwayland-satellite";
          rev = "536bd32";
          hash = "sha256-BUE41HjLIGPjq3U8VXPjf8asH8GaMI7FYdgrIHKFMXA=";
        };

        cargoDeps = final.rustPlatform.fetchCargoVendor {
          inherit (old) pname;
          inherit version src;
          hash = "sha256-16L6gsvze+m7XCJlOA1lsPNELE3D364ef2FTdkh0rVY=";
        };
      });
    })
  ];

  # List packages installed in unstable system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    #foot
    #ascii-draw
    atuin
    aria2
    pkgs-unstable.archipelago
    pkgs-unstable.ani-cli
    android-tools
    android-studio
    aspell
    aspellDicts.en
    #amberol
    #alpaca
    alejandra # nix file formatter
    apostrophe
    #ardour
    #alvr
    appimage-run
    #audio-sharing
    #base16-shell-preview
    #base16-universal-manager
    bat
    batmon
    #bear
    #blanket
    #blockbench
    #boxbuddy
    btop-rocm
    #blackbox-terminal
    #bibata-cursors
    #blender
    brightnessctl
    #bustle
    #cava
    #calibre # eReader library manager
    #cavalier
    cartero
    constrict
    clapgrep
    #clisp
    #celluloid
    #cartridges
    collision
    #ckan # KSP Mod Manager
    #cartero
    commit
    cosmic-files
    cosmic-settings
    #cubiomes-viewer
    #davinci-resolve
    #dart-sass
    #decibels
    delta
    discord
    #decker
    #drawing
    #decker
    docker
    #dotnet-sdk_9
    dotnet-sdk_10
    #dotnet-sdk_11
    #dialect
    distrobox
    distroshelf
    #dust
    dysk
    #enter-tex

    (pkgs.callPackage ./emacs-package.nix {
      inputs = inputs;
      pkgs-unstable = pkgs-unstable;
      useDefaultConfig = false;
    })

    #exhibit
    eloquent
    euphonica
    clinfo
    clang-tools

    #easyeffects
    eyedropper
    eza
    f3d
    fastfetch
    ffmpeg
    ffmpegthumbnailer

    foliate
    fd
    file-roller
    #fishPlugins.tide
    #filezilla
    #footage
    fragments
    fractal
    #gedit
    #geany
    gearlever # appimage integrator
    #(pkgs-unstable.gimp3-with-plugins.override {
    #  plugins = with pkgs-unstable.gimp3Plugins; [
    #gmic
    #  ];
    #})
    gimp3
    #gradia

    #gowall # cli to convert images and icons to color themes
    #gradience
    #glaxnimate

    sushi
    totem
    nautilus
    nautilus-python
    #gnome-software
    gnome-tweaks
    #gnome-sound-recorder
    #gnome-maps
    #ghex
    #gnome-graphs
    #gnome-frog
    #gnome-extension-manager
    #gnome-obfuscate
    dconf-editor
    zenity
    #gnome-podcasts
    #gnome-decoder
    #gnomecast # chrome cast

    #github-desktop
    gh
    halftone
    handbrake
    pkgs-unstable.heroic
    #health
    crosspipe
    helix
    hyfetch

    #iconic
    identity
    iotop
    impression
    itch
    krita
    #keypunch
    komikku
    #kooha
    killall

    #kdePackages.kate
    #kdePackages.dolphin #removed because it caused firefox to ignore default file manager and open dolphin instead
    #kdePackages.kdenlive
    #kdePackages.xwaylandvideobridge
    #kdePackages.kfind
    kdePackages.qtstyleplugin-kvantum
    libsForQt5.qtstyleplugin-kvantum

    libreoffice
    libsForQt5.qt5ct
    qt6Packages.qt6ct

    lazygit
    libclang
    lazydocker
    localsend
    lutris
    mangohud
    #mangojuice # mangohud is declarative so this doesnt work
    #macchina
    meld
    #marker
    #metronome
    # micro
    # monophony
    #mousam
    #moonlight-qt
    mpv
    mullvad-vpn
    #mousai
    mission-center
    nautilus-open-any-terminal
    ncdu
    #neofetch
    newsflash
    nextcloud-client
    #newsflash
    nil
    nh
    #inputs.nvf-config.packages.${pkgs.stdenv.system}.default
    nvtopPackages.full
    libnotify
    nix-tree
    #onlyoffice-desktopeditors
    #obsidian
    #obs-studio
    #paperwork
    #parsec-bin
    paleta
    papers
    #paper-clip
    pciutils
    pdfarranger
    #protonup-qt
    protonplus
    protontricks
    prismlauncher
    powertop # This *DOESN'T* enable the service (that's separate) but it does allow the powertop to be run in the terminal
    #popsicle
    #pods
    #pitivi
    # pinta
    #pixelorama
    #ptyxis
    # pipeline
    #pgadmin4-desktopmode
    #pika-backup
    parabolic
    poptracker #randomizer tracker for archipelago
    #psensor #deprecated due to lack of maintenence

    rocmPackages.clr
    rocmPackages.rocblas
    rocmPackages.hipblas

    qtscrcpy

    #r2modman
    # razergenie
    ripgrep
    #recordbox
    #pkgs-unstable.renpy
    #rstudio
    #rocm-opencl-icd doesnt exist anymore?
    #rocm-opencl-runtime
    #sly
    scrcpy
    shortwave
    setzer
    # share-preview
    smile
    #superTuxKart
    #showtime
    sqlitebrowser
    #sqlitestudio
    switcheroo
    #sysprof
    # speedtest
    #tangram
    textpieces

    #(pkgs.texlive.combine {
    #  inherit
    #    (pkgs.texlive)
    #    scheme-tetex
    #    enumitem
    #    sourcesanspro
    #    tcolorbox
    #    synctex
    #    xstring
    #    fontawesome5
    #    ;
    #})
    texliveFull

    texturepacker
    textcompare
    television
    #trenchbroom
    #trackma
    trackma-gtk
    tic-80
    tldr
    #turtle
    thunderbird
    tuba
    # upscaler
    valent
    # vesktop
    vlc
    vscode.fhs
    #video-trimmer
    wineWow64Packages.stable
    #warp
    webp-pixbuf-loader
    #(pkgs-unstable.winboat.override { nodejs_24 = pkgs.nodejs_24; })
    winboat
    #winboat
    #wike
    #x2goclient
    thunar
    varia
    # ventoy-full-qt
    yt-dlp
    youtube-tui
    yazi
    #uwuify
    zed-editor
    #zellij

    #inputs.nixos-conf-editor.packages.${system}.nixos-conf-editor
    #inputs.nix-software-center.packages.${system}.nix-software-center

    #inputs.pip2nix.defaultPackage.${system}
  ];
}
