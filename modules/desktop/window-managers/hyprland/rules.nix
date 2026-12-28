{
  flake.modules.nixos.window-manager_hyprland = let
    dlg = rule:
      rule
      // {
        float = true;
        center = true;
      };
  in {
    hm.wayland.windowManager.hyprland.settings = {
      window_rule = [
        {
          name = "suppress-maximize-events";
          match.class = ".*";
          suppress_event = "maximize";
        }
        {
          name = "tiled-no-effects";
          match.float = false;
          no_shadow = true;
          no_wobble = true;
        }
        {
          name = "fix-xwayland-drags";
          match = {
            class = "^$";
            title = "^$";
            xwayland = true;
            float = true;
            fullscreen = false;
            pin = false;
          };
          no_focus = true;
        }

        {
          name = "zen-workspace";
          match.class = "^zen-beta$";
          workspace = "3";
        }

        (dlg {
          name = "portal-dialogs";
          match.class = "^(xdg-desktop-portal-gtk|hyprland-file-picker|hyprland-share-picker)$";
          size = ["monitor_w * 0.55" "monitor_h * 0.65"];
          dim_around = true;
        })
        (dlg {
          name = "toolkit-file-dialogs";
          match.title = "^(Open Files?|Open Folder|Save( File| As)?|File Upload|Select (a )?(File|Files|Folder).*|Choose.*|Export.*|Import.*|Upload.*)$";
          size = ["monitor_w * 0.55" "monitor_h * 0.65"];
        })

        (dlg {
          name = "nautilus-dialogs";
          match = {
            class = "^org\\.gnome\\.Nautilus$";
            title = "^(.*Properties|Open With.*|Preferences|Compress.*|Extract.*)$";
          };
        })

        {
          name = "browser-sharing-indicator";
          match = {
            class = "^zen-beta$";
            title = "^.*Sharing Indicator$";
          };
          float = true;
          pin = true;
          no_initial_focus = true;
          no_focus = true;
        }
        (dlg {
          name = "browser-library";
          match = {
            class = "^zen-beta$";
            title = "^(Library|About (Mozilla )?Zen.*)$";
          };
          size = [900 600];
        })

        {
          name = "browser-pip";
          match = {
            class = "^zen-beta$";
            title = "^Picture-in-Picture$";
          };
          float = true;
          pin = true;
          keep_aspect_ratio = true;
          no_wobble = true;
          no_initial_focus = true;
          size = [600 340];
          move = ["monitor_w - window_w - 24" "monitor_h - window_h - 24"];
        }

        {
          name = "mpv-no-wobble";
          match.class = "^mpv$";
          no_wobble = true;
        }

        (dlg {
          name = "noctalia-window";
          match.class = "^dev\\.noctalia\\.Noctalia$";
          size = [1080 900];
        })

        {
          name = "inhibit-idle-fullscreen-media";
          match.class = "^(mpv|zen-beta)$";
          idle_inhibit = "fullscreen";
        }
      ];

      layer_rule = [
        {
          name = "noctalia";
          match.namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$";
          blur = true;
          blur_popups = true;
          ignore_alpha = 0.5;
          no_anim = true;
          xray = true;
        }
      ];
    };
  };
}
