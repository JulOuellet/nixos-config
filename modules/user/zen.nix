{zen-browser, ...}: {
  imports = [
    zen-browser.homeModules.default
  ];

  programs.zen-browser = {
    enable = true;

    policies = {
      ExtensionSettings = {
        # Bitwarden
        "{446900e4-71c2-419f-a6a7-df9c091e268b}" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/bitwarden-password-manager/latest.xpi";
          installation_mode = "force_installed";
        };
        # uBlock Origin
        "uBlock0@raymondhill.net" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
          installation_mode = "force_installed";
        };
      };

      DisableFirefoxScreenshots = true;
      DisplayBookmarksToolbar = "never";
      DontCheckDefaultBrowser = true;
    };

    profiles.default = {
      pinsForce = true;
      pinsForceAction = "demote";

      pins = {
        "YouTube" = {
          url = "https://www.youtube.com";
          position = 100;
          isEssential = true;
        };
        "GitHub" = {
          url = "https://github.com";
          position = 101;
          isEssential = true;
        };
        "ChatGPT" = {
          url = "https://chatgpt.com";
          position = 102;
          isEssential = true;
        };
        "Claude" = {
          url = "https://claude.ai";
          position = 103;
          isEssential = true;
        };
      };
    };
  };
}
