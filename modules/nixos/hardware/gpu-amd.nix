# ░▒▓ GPU-AMD ▓▒░ ──────────────────────────────────────────────
# scope    SYSTEM
# concern  AMD GPU only: drivers, Vulkan, OpenCL
# owns     hardware.graphics · hardware.amdgpu
# debug    vulkaninfo --summary · amdgpu_top · lsmod | grep amdgpu
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  hardware.amdgpu = {
    initrd.enable = true;
    opencl.enable = true;
  };

  environment.systemPackages = [ pkgs.amdgpu_top ];

  # FALLBACK: only if Steam/Wine cannot find Vulkan, re-add (it used to be set):
  # environment.sessionVariables = {
  #   AMD_VULKAN_ICD = "RADV";
  #   VK_ICD_FILENAMES = "/run/opengl-driver/share/vulkan/icd.d/radeon_icd.x86_64.json";
  # };
}
