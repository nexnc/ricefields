# ░▒▓ SSH ▓▒░ ──────────────────────────────────────────────────
# scope    SYSTEM
# concern  the SSH *server* (client config is in modules/home/security/ssh.nix)
# owns     services.openssh
# debug    systemctl status sshd · sshd -T
# ──────────────────────────────────────────────────────────────

_: {
  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      PermitRootLogin = "no";
    };
  };
}
