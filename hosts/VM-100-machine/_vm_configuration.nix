{
  lib,
  modulesPath,
  ...
}: {
  imports = [(modulesPath + "/profiles/qemu-guest.nix")];

  boot.initrd.availableKernelModules = ["virtio_pci" "virtio_blk" "virtio_scsi" "xhci_pci" "ahci" "sd_mod" "sr_mod"];
  boot.kernelParams = ["video=Virtual-1:1920x1080"];

  # virtio disks have no by-id serials, so find the pool by partition label.
  boot.zfs.devNodes = "/dev/disk/by-partlabel";

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  services.qemuGuest.enable = true;
}
