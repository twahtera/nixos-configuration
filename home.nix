{ config, inputs, pkgs, ... }:

{
  imports = [ inputs.home-manager.nixosModules.home-manager ];

  home-manager.users.${config.my.userName} = { config, inputs, pkgs, ...}: {

    home.keyboard = null;

    home.packages = [
      # devenv
      pkgs.devenv

      pkgs.anki
      pkgs.arandr
      pkgs.aws-vault
      pkgs.aria2
      #    pkgs.arduino
      #    pkgs.autoconf
      #pkgs.audacity
      #pkgs.awscli2
      pkgs.aws-iam-authenticator

      #    pkgs.automake
      pkgs.bashmount
      pkgs.brightnessctl
      #    pkgs.beekeeper-studio
      #pkgs.binutils-unwrapped
      #pkgs.bitwarden-desktop
      pkgs.cachix
      pkgs.cantarell-fonts
      pkgs.chromium
      pkgs.cheese
      pkgs.gthumb
      pkgs.git
      pkgs.gcc
      pkgs.dbeaver-bin
      pkgs.bind
      pkgs.bruno
      pkgs.bluetui
      pkgs.dmenu
      pkgs.evince
      (pkgs.emacs.override { imagemagick = pkgs.imagemagickBig; })

      #pkgs.eagle
      pkgs.exiftool
      pkgs.feh
      pkgs.file
      pkgs.fira-code # monospace font with ligatures
      pkgs.firefox
      pkgs.foliate
      #(pkgs.freecad.override { spaceNavSupport = false; }) # spaceNavSupport causes segfault on start
      pkgs.freecad
      pkgs.peek
      pkgs.python3
      pkgs.ghc
      pkgs.gimp
      #pkgs.glxinfo
      pkgs.gnumake
      pkgs.gparted
      pkgs.gphoto2
      pkgs.graphviz
      pkgs.ispell
      pkgs.imagemagick
      #pkgs.inkscape
      pkgs.jdk
      pkgs.jq
      #pkgs.kicad
      pkgs.killall
      pkgs.kitty
      pkgs.kitty-img
      pkgs.kitty-themes
      pkgs.keepassxc
      pkgs.libnotify
      pkgs.libreoffice-stable
      pkgs.lorri
      pkgs.lm_sensors
      pkgs.rsbkb
      #pkgs.spotifywm
      #pkgs.super-slicer
      #pkgs.musescore
      pkgs.mermaid-cli
      pkgs.mcelog
      pkgs.ncspot
      pkgs.mullvad-vpn
      pkgs.mosh
      pkgs.nix-index
      pkgs.nmap
      pkgs.ntfsprogs
      pkgs.nodejs
      pkgs.openscad
      pkgs.openvpn
      pkgs.pandoc
      pkgs.poppler-utils
      pkgs.pavucontrol
      pkgs.plantuml
      pkgs.powertop
      pkgs.postgresql_17
      pkgs.pgcli
      pkgs.pydf
      pkgs.qjackctl
      pkgs.ripgrep
      pkgs.rust-analyzer-unwrapped
      pkgs.obs-studio
      pkgs.prusa-slicer
      #pkgs.solvespace
      pkgs.sqlcmd
      pkgs.slock
      pkgs.slack
      pkgs.signal-desktop
      #pkgs.stack
      pkgs.steam #often fails to build
      #pkgs.syncthing-gtk
      pkgs.sqlite
      pkgs.tree
      pkgs.transmission_4-gtk
      pkgs.texliveSmall
      pkgs.unison-ucm
      pkgs.rxvt-unicode-emoji
      pkgs.units
      pkgs.unzip
      pkgs.mpv
      pkgs.v4l-utils
      pkgs.vlc
      pkgs.wally-cli # flasher for ergodox
      pkgs.wrk2
      pkgs.whois
      pkgs.wirelesstools
      pkgs.thunar
      pkgs.xbacklight
      pkgs.xev
      pkgs.xkill
      pkgs.xmodmap
      pkgs.xsettingsd
      # (pkgs.yt-dlp.overrideAttrs (oldAttrs: rec {
      #   version = "2026.08.19";
      #   src = pkgs.fetchFromGitHub {
      #     owner = "yt-dlp";
      #     repo = "yt-dlp";
      #     tag = version;
      #     sha256 = "sha256-BM5ZeGTmHq+1xH6G/zsuCtjLgYgfRA11ya0zIHK5p4g=";
      #   };
      # }))
      pkgs.yt-dlp
      #pkgs.zotero
      pkgs.zlib
    ];

    programs.vscode = {
      enable = true;
      package = pkgs.vscode.fhs;
    };

    # Configure cursor theme and size
    home.pointerCursor = {
      enable = true;
      name = "capitaine-cursors";
      package = pkgs.capitaine-cursors;
      size = 32;  # Adjust size as needed (32, 48, 64 are common)

      # Enable for different toolkits
      gtk.enable = true;
      x11.enable = true;
    };

    programs.kitty = {
      enable = true;
      shellIntegration.enableFishIntegration = true;

      settings = {
        auto_reload_config = -1;
        confirm_os_window_close = 0;
        allow_remote_control = true;
        scrollback_lines = 100000;
        "map ctrl+shift+1" = "set_colors ~/.config/kitty/ANSI\\ 1987.conf";
        "map ctrl+shift+2" = "set_colors ~/.config/kitty/Adventure\\ Time.conf";
        "map ctrl+shift+3" = "set_colors ~/.config/kitty/Aquarium\\ Dark.conf";
        "map ctrl+shift+4" = "set_colors ~/.config/kitty/Afterglow.conf";
      };
    };

    programs.mpv = {
      enable = true;
      bindings = {
        MBTN_LEFT = "cycle pause";
      };
    };

    # Also set GTK theme settings
    gtk = {
      enable = true;
    };

    home.sessionVariables = {
      GTK_IM_MODULE="ibus";
      QT_IM_MODULE="ibus";
      AWS_VAULT_BACKEND="file";
      AWS_SESSION_TOKEN_TTL="8h";

      EDITOR="emacsclient";
      VISUAL="emacsclient";
    };

    home.file.".local/share/applications/emacsclient.desktop".text =
      ''
    [Desktop Entry]
    Name=Emacs Client
    Exec=emacsclient %u
    Icon=emacs-icon
    Type=Application
    Terminal=false
    MimeType=x-scheme-handler/org-protocol;
    '';

    home.file.".local/share/applications/ytdlp-get.desktop".text =
      ''
    [Desktop Entry]
    Name=Ytdlp-stream Protocol handler
    Exec=ytdlp-get %u
    Type=Application
    MimeType=x-scheme-handler/ytdlp-get;
    NoDisplay=true
    '';

    home.file.".psqlrc".text =
      ''
    \set QUIET 1
    \set PROMPT1 '%n@%/%R%#%x '
    \x auto
    \set ON_ERROR_STOP on
    \set ON_ERROR_ROLLBACK interactive

    \pset null '¤'
    \pset linestyle 'unicode'

    \pset unicode_border_linestyle single
    \pset unicode_column_linestyle single
    \pset unicode_header_linestyle double

    set intervalstyle to 'postgres_verbose';

    \setenv LESS '-iMFXSx4R'
    \setenv EDITOR 'emacsclient'

    \unset QUIET
    '';

    home.file.".config/yt-dlp/plugins/yhdm/yt_dlp_plugins/extractor/fencingtv.py".text =
      ''
    from yt_dlp.extractor.common import InfoExtractor
    from yt_dlp.utils import ExtractorError, parse_iso8601, traverse_obj


    class FencingTVIE(InfoExtractor):
        _VALID_URL = r'https?://(?:www\.)?fencingtv\.com/competitions/(?P<competition>[\w-]+)/rewatch/(?P<id>[\w-]+)'
        _TESTS = [{
            'url': 'https://fencingtv.com/competitions/asian-championship-2026/rewatch/mens-foil-teams-womens-epee-teams-finals',
            'info_dict': {
                'id': 'asian-championship-2026-mens-foil-teams-womens-epee-teams-finals',
                'ext': 'mp4',
                'title': str,
            },
            'skip': 'Requires a fencingtv.com account with access to the competition',
                                          }]

        def _real_extract(self, url):
            competition_slug, block_slug = self._match_valid_url(url).group('competition', 'id')
            display_id = f'{competition_slug}-{block_slug}'

            webpage = self._download_webpage(url, display_id)
            nuxt_data = self._search_nuxt_json(webpage, display_id)

            competition = next((
                item for query in traverse_obj(nuxt_data, ('state', '$svue-query', 'queries', ...))
                for item in traverse_obj(query, ('state', 'data', 'body', 'data', lambda _, v: isinstance(v, dict)))
                if item.get('slug') == competition_slug and isinstance(item.get('blocks'), list)
                        ), None)
            if not competition:
                raise ExtractorError('Unable to find competition data', video_id=display_id)

            block = next((
                block for block in competition['blocks']
                if block.get('slug') == block_slug
                ), None)
            if not block:
                raise ExtractorError('Unable to find block data', video_id=display_id)

            stream_channels = self._download_json(
                f'https://fencingtv.com/api/competition/competitions/{competition["id"]}/blocks/{block["id"]}/stream-channels',
                display_id, note='Downloading stream channel list')
            video_id = traverse_obj(stream_channels, ('data', 0, 'videoId'))
            if not video_id:
                raise ExtractorError('Unable to find video id', video_id=display_id)

            playback = self._download_json(
                f'https://fencingtv.com/api/video/videos/{video_id}/playback',
                display_id, note='Downloading playback info')

            formats, subtitles = self._extract_m3u8_formats_and_subtitles(
                playback['url'], display_id, 'mp4')

            return {
                'id': display_id,
                'title': f'{competition.get("name")} - {block.get("name")}' if competition.get('name') else block.get('name') or block_slug,
                'description': block.get('description'),
                'timestamp': traverse_obj(block, ('startDate', {parse_iso8601})),
                'formats': formats,
                'subtitles': subtitles,
            }
    '';

    home.file."bin" = {
      enable = true;
      executable = true;
      recursive = true;
      source = ./bin;
    };

    xdg = {
      mime.enable = true;
      mimeApps.enable = true;

      mimeApps.associations.added = {
        "x-scheme-handler/http" = ["firefox.desktop"];
        "application/x-extension-htm" = ["firefox.desktop"];
        "application/x-extension-html" = ["firefox.desktop"];
        "application/x-extension-shtml" = ["firefox.desktop"];
        "application/x-extension-xht" = ["firefox.desktop"];
        "application/x-extension-xhtml" = ["firefox.desktop"];
        "application/xhtml+xml" = ["emacsclient.desktop"];
        "text/xml" = ["emacsclient.desktop"];
        "text/html" = ["firefox.desktop"];
        "x-scheme-handler/org-protocol" = ["emacsclient.desktop"];
        "x-scheme-handler/ytdlp-get" = ["ytdlp-get.desktop"];
        "image/jpeg" = ["firefox.desktop"];
      };

      mimeApps.defaultApplications = {
        "application/pdf" = [ "okularApplication_pdf.desktop" ];
        "x-scheme-handler/https" = [ "firefox.desktop" ];
        "x-scheme-handler/http" = [ "firefox.desktop" ];
        "x-scheme-handler/ftp" = [ "firefox.desktop" ];
        "x-scheme-handler/chrome" = [ "firefox.desktop" ];
        "x-scheme-handler/about" = ["firefox.desktop"];
        "x-scheme-handler/unknown" = ["firefox.desktop"];
        "text/html" = [ "firefox.desktop" ];
        "application/x-extension-htm" = [ "firefox.desktop" ];
        "application/x-extension-html" = [ "firefox.desktop" ];
        "application/x-extension-shtml" = [ "firefox.desktop" ];
        "application/xhtml+xml" = [ "firefox.desktop" ];
        "application/x-extension-xhtml" = [ "firefox.desktop" ];
        "application/x-extension-xht" = [ "firefox.desktop" ];
        "x-scheme-handler/msteams" = ["msteams"];
        "text/xml" = ["emacsclient.desktop"];
      };
    };

    programs.htop = {
      enable = true;
      settings = {
        highlight_base_name = true;
        hide_threads = true;
      };
    };


    programs.direnv.enable = true;
    programs.direnv.nix-direnv.enable = true;
    programs.direnv.enableBashIntegration = true;
    programs.fzf.enable = true;
    programs.z-lua = {
      enable = true;
      enableFishIntegration = true;
      enableAliases = true;
      options = ["enhanced" "fzf"];
    };
    programs.keychain = {
      enable = true;
      enableFishIntegration = false; # this is broken
    };

    programs.home-manager.enable = true;
    programs.man.enable = true;

    programs.fish = {
      enable = true;

      interactiveShellInit =
        ''
    set -gx PATH ~/bin $PATH

    if status is-login
        keychain --clear --quiet
    end

    if test -f ~/.keychain/(hostname)-gpg-fish
        source ~/.keychain/(hostname)-gpg-fish
    end

    if test -f ~/.keychain/(hostname)-fish
       source ~/.keychain/(hostname)-fish
    end
    '';
    };

    # use bash as login shell but exec fish when interactive
    programs.bash = {
      initExtra = ''
    if [[ $(${pkgs.procps}/bin/ps --no-header --pid=$PPID --format=comm) != "fish" && -z ''${BASH_EXECUTION_STRING} ]]
    then
      shopt -q login_shell && LOGIN_OPTION='--login' || LOGIN_OPTION=""
      exec ${pkgs.fish}/bin/fish $LOGIN_OPTION
    fi
  '';
    };


    programs.autorandr = {
      enable = true;
      profiles = {
        "kaketsugi" = {
          fingerprint = {
            DisplayPort-1 = "00ffffffffffff0006b3f2320101010123220104b54628783b0ad5af4e3eb5240e5054254a008140818081c0a940d1c00101010101014dd000a0f0703e8030203500bb8b2100001a000000fd0c30f0ffffea010a202020202020000000fc00504733325543444d0a20202020000000ff0053384c4d51533135313536370a02fa020344f154767561605f5e5d3f40101f2221200413121103022309070783010000e305c000e60605018b4d01e200ea741a0000030330f000a08b014d01f0000000008900565e00a0a0a0295030203500bb8b2100001ab8bc0050a0a0555008206800bb8b2100001a0000000000000000000000000000000000000000000000eb7012790300030164ca9c0104ff099f002f801f009f05b20002000400ceac0104ff0e9f006f801f006f087e0076000400e7610104ff0e9f002f801f006f08680002000400ef8e0304ff0e9f002f801f006f080c01020004005fe400047f07b3003f803f0037044f0002000400000000000000000000000000000000000000e490";
          };
          config = {
            DisplayPort-1 = {
              enable = true;
              mode = "3840x2160";
              rate = "240.00";
              primary = true;
            };
          };
        };
      };
    };

    services.flameshot = {
      enable = true;
    };

    programs.jujutsu = {
      enable = true;
      settings = {
        user = {
          email = "tuukka@wahtera.fi";
          name = "Tuukka Wahtera";
        };
      };
    };


    programs.claude-code = {
      enable = true;
      settings = {
        permissions = {
          allow = [
            "Bash(git diff:*)"
            "Edit"
          ];
          ask = [
            "Bash(git push:*)"
          ];
          defaultMode = "acceptEdits";
          deny = [
            "WebFetch"
            "Bash(curl:*)"
            "Read(./.env)"
            "Read(*/.env)"
            "Read(*/.envs/*)"
            "Read(*/.envrc)"
            "Read(./secrets/*)"
          ];
          disableBypassPermissionsMode = "disable";
        };
      };
    };
    # This value determines the home Manager release that your
    # configuration is compatible with. This helps avoid breakage
    # when a new home Manager release introduces backwards
    # incompatible changes.
    #
    # You can update home Manager without changing this value. See
    # the home Manager release notes for a list of state version
    # changes in each release.
    home.stateVersion = "24.11";
  };
}
