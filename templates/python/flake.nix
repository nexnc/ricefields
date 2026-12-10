{
  description = "Python dev shell";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";

  outputs = { nixpkgs, ... }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (s: f nixpkgs.legacyPackages.${s});
    in {
      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          packages = with pkgs; [ python3 uv ];
          shellHook = ''
            echo "──────────────────────────────────────────────────"
            echo "   Python (uv) Environment Active"
            echo "   Python: $(python3 --version)"
            echo "   uv:     $(uv --version)"
            echo "──────────────────────────────────────────────────"
          '';
        };
      });
    };
}
