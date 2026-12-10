# ░▒▓ LIBVIRT ▓▒░ ──────────────────────────────────────────────
# scope    SYSTEM
# concern  KVM/QEMU virtual machines
# owns     virtualisation.libvirtd · virt-manager · virbr0 trust
# debug    virsh list --all · systemctl status libvirtd
# ──────────────────────────────────────────────────────────────

{ config, lib, pkgs, ... }:
{
  virtualisation = {
    libvirtd = {
      enable = true;
      qemu = {
        package = pkgs.qemu_kvm;
        runAsRoot = true;
        swtpm.enable = true;
      };
    };
    spiceUSBRedirection.enable = true;
  };

  programs.virt-manager.enable = true;
  users.users.${config.user.name}.extraGroups = [ "libvirtd" ];
  networking.firewall.trustedInterfaces = [ "virbr0" ];

  # HACK: start VMs' daemons after the desktop so login is not delayed.
  systemd.services.libvirtd = {
    after = [ "graphical.target" ];
    wantedBy = lib.mkForce [ "graphical.target" ];
  };
  systemd.services.libvirt-guests = {
    after = [ "graphical.target" ];
    wantedBy = lib.mkForce [ "graphical.target" ];
  };
}
