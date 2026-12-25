# /etc/nixos/packages.nix
{ pkgs, inputs, ... }:

  let
    stable = import inputs.nixpkgs-stable {
      system = pkgs.system;
      config.allowUnfree = true;
    }; # ---> enables me to use stable.<pkgname> to add apps from stable branch

    # Creates a .desktop file for Nomacs in the Nix store so that
    # file managers list it in "Open With" for image files.
    # The Nomacs nixpkgs package doesn't ship its own .desktop file,
    # so we declare the MIME types it supports here.
    nomacsDesktop = pkgs.makeDesktopItem {
      name = "nomacs";
      desktopName = "Nomacs";
      genericName = "Image Viewer";
      exec = "nomacs %U";
      icon = "nomacs";
      type = "Application";
      categories = [ "Graphics" "Viewer" ];
      mimeTypes = [
        "image/jpeg"
        "image/png"
        "image/gif"
        "image/bmp"
        "image/tiff"
        "image/webp"
        "image/svg+xml"
        "image/x-psd"
        "image/x-xcf"
        "image/heic"
        "image/heif"
        "image/x-raw-adobe"
        "image/x-canon-cr2"
        "image/x-nikon-nef"
        "image/x-panasonic-raw"
        "image/x-sony-arw"
        "image/x-fuji-raf"
        "image/x-pentax-raw"
        "image/x-olympus-orf"
        "image/x-minisoftware-raw"
        "image/x-panasonic-raw2"
        "image/x-sony-srf"
        "image/x-sony-sr2"
      ];
    };



  in {

    # Allow unfree packages
    nixpkgs.config.allowUnfree = true;

    # Enabling Flatpak
    services.flatpak = {
      enable = true;

      packages = [
        # "com.heroicgameslauncher.hgl"
        "org.localsend.localsend_app"
        "org.freedownloadmanager.Manager"
        "hu.irl.cameractrls"
        "org.vinegarhq.Sober"

      ];
    };


    # Enabling Appimage support

    programs.appimage = {
      enable = true;
      binfmt = true;
    };


    # Required for Pressure Vessel / Steam Runtime containers
    boot.kernel.sysctl = {
      "kernel.unprivileged_userns_clone" = 1;
    };

    # Getting Waydroid for android apps
    virtualisation.waydroid.enable = true;





    # Get Obsidian from stable
#     nixpkgs.overlays = [
#       (final: prev: {
#         obsidian = (import inputs.nixpkgs-stable {
#           inherit (prev.stdenv.hostPlatform) system;
#           config.allowUnfree = true;
#         }).obsidian;
#       })
#     ];


    programs.gamemode.enable = true;


    # List packages installed in system profile.
    # You can use https://search.nixos.org/ to find more packages (and options).

    environment.systemPackages = with pkgs; [
      # Organize these later:


      ### ⭐️ ---------- ESSENTIALS ---------- ###
      kdePackages.dolphin
      python3
      uv
      kdePackages.kio-admin
      wget
      git
      aria2
      rofi
      appimage-run
      p7zip-rar
      unrar
      alacritty
      dotool
      libinput # req for bongo cat widget
      gparted
      #------------------------------#
      # at least req for emoji stuff:
      wtype
      ydotool
      wl-clipboard
      yad #trying to make a simple ui for my emoji picker
      #------------------------------#
      #------------------------------#
      # Dependencies of the Screen Capture Toolbar plugin
      grim
      slurp
      gpu-screen-recorder
      ffmpeg
      jq
      # pipewire # already defined in configuration.nix
      pulseaudio
      libpulseaudio
      satty
      # wl-clipboard # already defined in the emoji stuff section in this file
      #------------------------------#
      steam-run





      ### ⭐️ ---------- Utilities ---------- ### (not arranged yet)
      btop
      motrix
      p7zip
      smile
      atril
      # pandoc # NOT USING. for enhanced exporting in obsidian
      # texlive.combined.scheme-medium # NOT USNG. for enhanced exporting in obsidian
      yt-dlp
      bat
      gocryptfs
      micro # (better terminal text editor like nano with familiar keybinds)
      tesseract


      ### ⭐️ ---------- Software / Apps ---------- ###

      # Unorganised (not meant to be organized)
      remmina
      gocryptfs
      kdePackages.kdenlive
      obsidian # obsidian is here
      kdePackages.okular
      bemoji
      telegram-desktop
      discord
      persepolis
#       affinity-v3 # have added its input and overlay in flake.nix
      qimgv
      nomacs
      nomacsDesktop # creates the .desktop file so file managers know about it
      easyeffects
      onlyoffice-desktopeditors




      ### GAMES
      pysolfc
      libremines
      # gzdoom # runs GZDoom engine based games.
      ruffle
      lightspark
      pcsx2


      ### TEXT EDOTOR(S)
      neovim
      kdePackages.kate

      # Browsers
      brave-origin
      firefox-bin

      # Image Software
      gimp


      # Vid player
      mpv

      ### Terminal Emulators
      wezterm

      ### Gaming
      ppsspp

      ### Entertainment
      # stremio-linux-shell

      ### Gaming
      wineWow64Packages.staging # wine-staging (version with experimental features)
      winetricks # winetricks (all versions)
      wineWow64Packages.waylandFull # native wayland support (unstable)
      heroic
      gamemode





    ] ++ [

    # ---> add apps needed to be installed from the stable branch
      # stable.obsidian # EXAMPLE

    ];




    ####################
    # Package Settings #
    ####################


    # Enable localsend
    programs.localsend.enable = true;

    # Allow your user profile to use the virtual input device without root sudo prompts
    users.groups.uinput.members = [ "krishna" ];
    users.groups.ydotool.members = [ "krishna" ];

    # Enable the background background daemon for ydotool
    programs.ydotool.enable = true;

    # Chromium Browser Extiensions to be installed. Worked for brave.
      programs.chromium = {
          enable = true;

          extensions = [
              "jcokkipkhhgiakinbnnplhkdbjbgcgpe" # uBlock Origin
              "nngceckbapebfimnlniiiahkandclblb" # Bitwarden Password Manager
              "knemcdpkggnbhpoaaagmjiigenifejfo" # Claude Usage Tracker
              "mckfdaahjhmnchjihljdiakamamondld" # HTML Elements Screenshot
              "hlkljlkdinjnbfmclionhbefbnefcgll" # Microsoft to Microslop
              "mmioliijnhnoblpgimnlajmefafdfilb" # Shazam
              "nbokbjkabcmbfdlbddjidfmibcpneigj" # SmoothScroll
              "mnjggcdmjocbbbhaepdhchncahnbgone" # SponsorBlock for YouTube
              "ehehmcocpegbmagfhajbmeofolnpdfla" # YouTube Screenshot Button
              "eimadpbcbfnmbkopoojfekhnkhdbieeh" # Dark Reader
              "ihcppnlmkfeclmehgdhjkglkbmiemnmp" # FMHY SafeGuard
              "djlkbfdlljbachafjmfomhaciglnmkgj" # Motrix WebExtension
              "mdgdgieddpndgjlmeblhjgljejejkikf" # Youtube Redux

      ];
    };



  }
