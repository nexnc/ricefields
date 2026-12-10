# nexnc // NixOS

Flake-based NixOS + Home Manager configuration for **raven** (AMD workstation, niri + dms).
Built around three rules: **one concern per file**, **system vs user is a hard line**,
**everything is greppable**.

```
nixos-config/
├── flake.nix              inputs + wiring, nothing else
├── flake/                 flake-parts modules: hosts · templates · devshell
├── lib/mkHost.nix         the one constructor every host goes through
├── hosts/<host>/          machine-specific facts + the host's module list
├── modules/
│   ├── nixos/             SYSTEM scope (root, /etc, services)
│   └── home/              USER scope   (~, dotfiles, user apps)
├── templates/             per-project dev shells (rust · cpp · python)
├── secrets/               sops-encrypted, age keys
└── justfile               the daily interface
```

## The three scopes

| Scope  | Where | Rule of thumb |
|--------|-------|---------------|
| SYSTEM | `modules/nixos/` | needs root, touches `/etc`, runs as a system service |
| USER   | `modules/home/`  | only affects `~` or the user session |
| HOST   | `hosts/<host>/`  | true of exactly one machine (UUIDs, monitors, containers) |

The only SYSTEM⇄USER bridge is `modules/nixos/core/home-manager.nix`. Hosts choose which
user modules apply in `hosts/<host>/home.nix`. Home Manager runs as a NixOS module with
`useGlobalPkgs`, so there is a single nixpkgs and a single unfree policy.

**Imports are the feature flags.** There is no `profile.desktop` boolean: a host that
imports `modules/nixos/desktop` has a desktop, one that doesn't, doesn't. To see what a
host is, read its `default.nix`; it should be nothing but an import list and a few options.

## File header

Every `.nix` file starts with the same block:

```nix
# ░▒▓ GPU-AMD ▓▒░ ──────────────────────────────────────────────
# scope    SYSTEM
# concern  AMD GPU only: drivers, Vulkan, OpenCL
# owns     hardware.graphics · hardware.amdgpu
# debug    vulkaninfo --summary · amdgpu_top · lsmod | grep amdgpu
# ──────────────────────────────────────────────────────────────
```

* **scope**: `SYSTEM`, `USER`, `HOST` or `FLAKE`
* **concern**: the single thing this file is about. If you need "and", split the file.
* **owns**: the option paths this file is responsible for.
* **debug**: the first command to run when this file misbehaves.

Greppable tags used in comments:

| Tag | Meaning |
|-----|---------|
| `# HACK:` | a workaround; `just hacks` lists them all |
| `# WHY:`  | a non-obvious decision |
| `# NOTE:` | something to know before changing it |
| `# TODO:` | unfinished |
| `# FALLBACK:` | commented-out config to restore if something breaks |

## Daily use

```
just            list recipes
just build      build without activating
just diff       build, then show package changes (nvd)
just switch     activate
just check      nix flake check --show-trace
just lint       statix + deadnix
just fmt        nixfmt everything
```

Run `direnv allow` once in the repo to get `just`, `nvd`, `statix`, `deadnix`, `nixfmt`.
Always `just diff` before `just switch`.

## Debugging cookbook

| Question | Command |
|----------|---------|
| Which file sets this option? | `just where services.ollama.enable` |
| What is its final value? | `just value services.ollama.enable` |
| Which files are user-scope? | `just scope USER` |
| Which workarounds exist? | `just hacks` |
| Explore the whole config | `just repl` then `config.<tab>` |
| Eval error with no location | `just check` (it passes `--show-trace`) |
| Home Manager failed on switch | `journalctl -u home-manager-nexnc` |
| A user service misbehaves | `systemctl --user status <unit>` |
| A path is "not found" in a flake | `git add -N` the new file; flakes only see tracked files |

## Adding things

**A module.** Create the file in the right scope directory with the header, add it to that
directory's `default.nix`. Put the abbreviations for a tool in the same file as the tool.
Settings that a module needs from another concern (e.g. a user group) are added by *that*
module (`users.users.<name>.extraGroups = [ "i2c" ];` lives in `hardware/i2c.nix`).

**A host.**

1. `cp -r hosts/raven hosts/<new>` and delete what isn't shared (containers, ai, storage).
2. Replace `hardware-configuration.nix` with the output of `nixos-generate-config` on that machine.
3. Edit the import list in `hosts/<new>/default.nix` (no desktop? drop `desktop`, `gaming`, and the `home/desktop`, `home/apps`, `home/media` entries).
4. Add `<new> = mkHost { hostname = "<new>"; modules = [ ../hosts/<new> ]; };` to `flake/hosts.nix`.

**A per-project dev shell.** `nix-init rust|cpp|python` inside a project runs
`nix flake init -t /etc/nixos#<name>`, locks it, and enables direnv. Templates live in
`templates/` as plain, real flakes. Bump their `nixpkgs` URL when the system channel moves.

## Secrets

sops-nix with an age key at `/var/lib/sops-nix/key.txt`. Shared secrets (user passwords)
are in `modules/nixos/core/sops.nix`. A host-only secret is declared **next to the thing
that uses it** (e.g. `hosts/raven/containers/cloudflared.nix`). Edit with
`sops secrets/<file>.yaml`.

## Known hacks

`just hacks` is the source of truth. Today: container/libvirt start ordering after
`graphical.target`, the greetd/home-manager unit overrides, and the greeter-user audio
conditions. Each has a comment; replace "carried over" with the real symptom when you
rediscover it.

## Changes from the previous layout

* `profile.desktop` and its `mkIf` wrappers removed; imports decide.
* `specialArgs.currentTheme` and `systemHostname` removed; use `profile.theme` and `osConfig.networking.hostName`.
* `hardware.nix` split into `gpu-amd`, `bluetooth`, `i2c`, `storage`; `networking.nix` split into networking/firewall/ssh; `packages.nix` dissolved into the module each package belongs to.
* Dev-shell flakes are real templates instead of `writeText` strings; `nix-init` wraps `nix flake init -t`.
* `import-tree` input dropped (imports are explicit); `mkHost` is now used.
* gnome-keyring is system-level only; gpg-agent is the sole SSH agent.
* Vulkan `VK_ICD_FILENAMES`/`AMD_VULKAN_ICD` removed (see the FALLBACK in `gpu-amd.nix`).
* Hardcoded Catppuccin colours removed from lazygit and zellij (stylix themes them); gitui and starship still hardcode theirs.
* `jj` difftastic config fixed (`merge-tools.difft`); the old keys were not jj settings.
* The `nixconfig` abbreviation now points at a file that exists.
