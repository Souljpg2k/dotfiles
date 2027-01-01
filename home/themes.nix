{ pkgs, config, ... }:
{
  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Classic";
    size = 24;
  };

  gtk = {
    enable = true;
    theme = {
      package = pkgs.adw-gtk3;
      name = "adw-gtk3-dark";
    };
    iconTheme = {
      package = pkgs.adwaita-icon-theme;
      name = "Adwaita";
    };
    font = {
      name = "Inter Display";
      size = 12;
    };
    gtk4 = {
      extraConfig = {
        gtk-application-prefer-dark-theme = true;
      };
    };
  };

  qt = {
    enable = true;
    platformTheme.name = "qtct";
    qt6ctSettings = {
      Appearance = {
        style = "Fusion";
        custom_palette = true;
        color_scheme_path = "${pkgs.qt6Packages.qt6ct}/share/qt6ct/colors/darker.conf";
        icon_theme = "breeze-dark";
        standard_dialogs = "default";
      };
      Interface = {
        stylesheets = "${config.xdg.configHome}/qt6ct/qss/dolphin.qss";
      };
      Fonts = {
        general = "\"Inter,12\"";
        fixed = "\"Hack Nerd Font,12\"";
      };
    };
  };

  qt.kde.settings = {
    kdeglobals = {
      UiSettings.ColorScheme = "qt6ct";
      Icons.Theme = "breeze-dark";
    };
    dolphinrc = {
      ContextMenu.ShowCopyMoveMenu = true;
    };
  };

  dconf = {
    enable = true;
    settings = {
      "org/gnome/desktop/interface" = {
        color-scheme = "prefer-dark";
      };
    };
  };

  xdg.configFile = {
    "menus/applications.menu".source =
      "${pkgs.kdePackages.plasma-workspace}/etc/xdg/menus/plasma-applications.menu";
  };

  xdg.configFile."hypr/hyprtoolkit.conf".text = ''
    icon_theme = breeze-dark
  '';

  xdg.configFile."qt6ct/qss/dolphin.qss".text = ''
    QToolBar, QStatusBar::item {
        border: none;
    }
    DolphinMainWindow PlacesPanel QScrollBar:vertical {
        width: 0px;
    }
  '';

  home.packages = with pkgs; [
    kdePackages.breeze-icons
  ];
}
