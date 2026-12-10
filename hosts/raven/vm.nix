# ░▒▓ VM ▓▒░ ───────────────────────────────────────────────────
# scope    HOST
# concern  test-only overrides; applies ONLY to `build-vm`, never to real raven
# owns     virtualisation.vmVariant
# debug    just vm
# ──────────────────────────────────────────────────────────────

{ config, lib, pkgs, ... }:
{
  virtualisation.vmVariant = {
    virtualisation = {
      memorySize = 8192;
      cores = 4;
      diskSize = 40960;
      qemu.options = [
        "-device virtio-vga-gl"
        "-display gtk,gl=on"
      ];
    };

    # No age key in the VM: clear sops secrets and use throwaway passwords.
    sops.secrets = lib.mkForce { };
    users.users.${config.user.name}.password = "test";
    users.users.root.password = "test";

    # Silence nixvim nixpkgs.source warning inside vmVariant.
    home-manager.users.${config.user.name}.programs.nixvim.nixpkgs.source = pkgs.path;

    # The tunnel token doesn't exist here, and portainer is pointless in a VM.
    virtualisation.oci-containers.containers = lib.mkForce { };
  };
}
