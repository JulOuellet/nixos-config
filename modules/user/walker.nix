{
  config,
  pkgs,
  walker,
  ...
}: let
  # Use the pinned BeautyLine artwork without installing its desktop-wide theme.
  beautyLine = pkgs.beauty-line-icon-theme.src;
  walkerIcons = pkgs.runCommand "walker-beautyline-icons" {} ''
    iconDir="$out/share/icons/hicolor/scalable/apps"
    mkdir -p "$iconDir"
    ln -s ${pkgs.hicolor-icon-theme}/share/icons/hicolor/index.theme "$out/share/icons/hicolor/index.theme"

    for icon in ${beautyLine}/apps/scalable/*.svg; do
      if [ -f "$icon" ] && grep -q '<svg' "$icon"; then
        name="''${icon##*/}"
        name="''${name%.svg}"
        name="''${name%-symbolic}"
        ln -sf "$icon" "$iconDir/$name-symbolic.svg"
      fi
    done

    # Match the icon names used by the NixOS desktop entries.
    ln -sf ${beautyLine}/apps/scalable/zen.svg "$iconDir/zen-browser-symbolic.svg"
    ln -sf ${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg "$iconDir/nix-snowflake-symbolic.svg"
  '';

  walkerPackage = pkgs.symlinkJoin {
    name = "walker-with-beautyline";
    paths = [walker.packages.${pkgs.stdenv.hostPlatform.system}.default];
    nativeBuildInputs = [pkgs.makeWrapper];
    postBuild = ''
      wrapProgram "$out/bin/walker" \
        --set-default XDG_DATA_DIRS /usr/local/share:/usr/share \
        --prefix XDG_DATA_DIRS : "${walkerIcons}/share"
    '';
    meta.mainProgram = "walker";
  };
in {
  imports = [
    walker.homeManagerModules.default
  ];

  programs.walker = {
    enable = true;
    package = walkerPackage;
    runAsService = true;

    config.theme = "frappe";

    themes.frappe.layouts.item_desktopapplications = ''
      <?xml version="1.0" encoding="UTF-8"?>
      <interface>
        <requires lib="gtk" version="4.0"/>
        <object class="GtkBox" id="ItemBox">
          <style><class name="item-box"/></style>
          <property name="spacing">10</property>
          <child>
            <object class="GtkImage" id="ItemImage">
              <style><class name="app-icon"/></style>
              <property name="pixel-size">24</property>
            </object>
          </child>
          <child>
            <object class="GtkBox" id="ItemTextBox">
              <style><class name="item-text-box"/></style>
              <property name="orientation">vertical</property>
              <property name="hexpand">true</property>
              <child>
                <object class="GtkLabel" id="ItemText">
                  <style><class name="item-text"/></style>
                  <property name="ellipsize">end</property>
                  <property name="xalign">0</property>
                </object>
              </child>
              <child>
                <object class="GtkLabel" id="ItemSubtext">
                  <style><class name="item-subtext"/></style>
                  <property name="ellipsize">end</property>
                  <property name="xalign">0</property>
                </object>
              </child>
            </object>
          </child>
          <child>
            <object class="GtkLabel" id="QuickActivation">
              <style><class name="item-quick-activation"/></style>
              <property name="valign">center</property>
            </object>
          </child>
        </object>
      </interface>
    '';

    themes.frappe.style = ''
      @define-color window_bg_color #303446;
      @define-color accent_bg_color #414559;
      @define-color theme_fg_color #c6d0f5;
      @define-color error_bg_color #e78284;
      @define-color error_fg_color #303446;

      * {
        all: unset;
        font-family: "JetBrainsMono Nerd Font", monospace;
        font-size: 13px;
        color: @theme_fg_color;
      }

      .box-wrapper {
        background: @window_bg_color;
        border-radius: 8px;
        padding: 16px;
        box-shadow: 0 8px 24px rgba(0, 0, 0, 0.25);
      }

      .search-container, .input, .item-box, .preview, popover {
        border-radius: 8px;
      }

      .input, popover {
        background: #292c3c;
        padding: 12px;
      }

      .input {
        caret-color: @theme_fg_color;
      }

      .input selection, child:selected .item-box, row:selected .item-box {
        background: @accent_bg_color;
      }

      .item-box {
        padding: 8px 10px;
      }

      .app-icon {
        color: #f4b8e4;
        -gtk-icon-style: symbolic;
        -gtk-icon-palette: success #f4b8e4, warning #f4b8e4, error #f4b8e4;
      }

      .item-subtext, .placeholder, .input placeholder, .keybind-bind {
        color: #a5adce;
        font-size: 12px;
      }

      .item-quick-activation, .keybind-label {
        background: #292c3c;
        border-radius: 4px;
        padding: 4px 6px;
      }

      .normal-icons { -gtk-icon-size: 16px; }
      .large-icons { -gtk-icon-size: 24px; }
      .item-image-text, .symbols .item-image { font-size: 24px; }
      .calc .item-text { font-size: 24px; }
      .preview .large-icons { -gtk-icon-size: 64px; }

      .keybinds { padding-top: 8px; }
      .keybind-button:hover { opacity: 0.75; }
      .todo.done .item-text-box, .bluetooth.disconnected { opacity: 0.5; }
      .todo.active { font-weight: bold; }
      .error { background: @error_bg_color; color: @error_fg_color; padding: 10px; }
      scrollbar { opacity: 0; }
    '';
  };
}
