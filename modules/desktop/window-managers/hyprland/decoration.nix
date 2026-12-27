{
  flake.modules.nixos.window-manager_hyprland = {
    hm.wayland.windowManager.hyprland.settings.config.decoration = {
      rounding = 4;
      rounding_power = 2;

      blur = {
        enabled = true;
        size = 8;
        passes = 3;
        noise = 0.0;
        contrast = 1.0;
        brightness = 1.0;
        vibrancy = 0.8;
        vibrancy_darkness = 0.0;
        xray = true;
        popups = true;
        new_optimizations = true;
        proportional = true;
      };

      wobble = {
        enabled = true;
        intensity = 0.6;
        stiffness = 180;
        damping = 11;
      };

      shadow = {
        enabled = true;
        range = 24;
        render_power = 3;
        offset = [0 8];
      };
    };
  };
}
