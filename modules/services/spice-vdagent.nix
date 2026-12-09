{
  flake.modules.nixos.service_spice-vdagent = {
    services.spice-vdagentd.enable = true;
  };
}
