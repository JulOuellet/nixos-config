{...}: {
  services.swaync = {
    enable = true;

    settings = {
      positionX = "right";
      positionY = "top";
      layer = "overlay";
      notification-window-width = 380;
      timeout = 5;
      timeout-low = 5;
      timeout-critical = 5;
    };

    style = ''
      :root {
        --cc-bg: #292c3c;
        --noti-bg: 48, 52, 70;
        --noti-bg-alpha: 1;
        --noti-bg-darker: #292c3c;
        --noti-bg-hover: #414559;
        --noti-bg-focus: transparent;
        --noti-close-bg: #414559;
        --noti-close-bg-hover: #51576d;
        --text-color: #c6d0f5;
        --text-color-disabled: #a5adce;
        --bg-selected: #ca9ee6;
        --border: none;
        --border-radius: 8px;
        --notification-icon-size: 32px;
        --font-size-summary: 13px;
        --font-size-body: 13px;
        font-family: "JetBrainsMono Nerd Font", monospace;
      }

      .notification.critical {
        --text-color: #ef9f76;
      }

      .notification-row .notification-background .notification .notification-default-action {
        padding: 12px;
      }

      /* Leave room around the popup for Walker's shadow. */
      .floating-notifications .notification-background {
        padding: 12px 24px 28px;
      }

      .floating-notifications .notification {
        box-shadow: 0 8px 24px rgba(0, 0, 0, 0.25);
      }
    '';
  };
}
