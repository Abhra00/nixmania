{
  flake.modules.nixos.service_gvfs = {username, ...}: {
    services.gvfs.enable = true;

    # home-manager#10203: HM's dconf activation runs before login with no XDG_RUNTIME_DIR
    # gvfsd then falls back to mounting ~/.gvfs.
    systemd.services."home-manager-${username}".environment.GIO_USE_VFS = "local";
  };
}
