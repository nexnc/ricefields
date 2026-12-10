# nexnc // NixOS — run `just` to list recipes
host := `hostname`

default:
    @just --list

# evaluate everything, with traces
check:
    nix flake check --show-trace

# build without activating
build:
    nixos-rebuild build --flake .#{{host}} --show-trace

# what would change? (build first)
diff: build
    nvd diff /run/current-system ./result

# activate now
switch:
    sudo nixos-rebuild switch --flake .#{{host}}

# activate on next boot only
boot:
    sudo nixos-rebuild boot --flake .#{{host}}

# interactive repl on this host
repl:
    nix repl .#nixosConfigurations.{{host}}

# which files define an option?   just where services.ollama.enable
where option:
    nix eval .#nixosConfigurations.{{host}}.options.{{option}}.definitionsWithLocations --apply 'map (d: d.file)'

# final value of an option        just value services.ollama.enable
value option:
    nix eval .#nixosConfigurations.{{host}}.config.{{option}}

# every file by scope             just scope USER
scope tag:
    rg -l '^# scope\s+{{tag}}' modules hosts flake lib

# every documented workaround
hacks:
    rg -n 'HACK:' modules hosts

# static analysis
lint:
    statix check .
    deadnix --fail .

# format everything
fmt:
    nix fmt

# bump all inputs
update:
    nix flake update

# boot a throwaway VM of this host
vm:
    nixos-rebuild build-vm --flake .#{{host}}
    ./result/bin/run-{{host}}-vm
