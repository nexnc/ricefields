# ░▒▓ DEVICE-TOOLS ▓▒░ ─────────────────────────────────────────
# scope    USER
# concern  inspecting and managing attached hardware and phones
# owns     usbutils · pciutils · android-tools · bluetui
# debug    lsusb · lspci · adb devices
# ──────────────────────────────────────────────────────────────

{ pkgs, ... }:
{
  home.packages = with pkgs; [
    usbutils
    pciutils
    android-tools
    universal-android-debloater
    bluetui
  ];

  programs.fish.shellAbbrs = {
    bt = "bluetui";
    headphone = "bluetoothctl connect E8:EE:CC:C7:CA:E6";
  };
}
