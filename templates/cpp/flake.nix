{
  description = "C++ dev shell";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";

  outputs = { nixpkgs, ... }:
    let
      # valgrind/gdb/nasm are not available on darwin, so linux only
      systems = [ "x86_64-linux" "aarch64-linux" ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (s: f nixpkgs.legacyPackages.${s});
    in {
      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          packages = with pkgs; [
            gcc15 llvmPackages_22.clang   # compilers
            cmake ninja                   # build systems
            gdb valgrind cppcheck         # diagnostics
            nasm binutils                 # low level
            pixi                          # package manager
          ];
          shellHook = ''
            export CC=clang
            export CXX=clang++
            # libs that Pixi/Conda binaries need at runtime
            export PIXI_NIX_LIBS="${pkgs.lib.makeLibraryPath [ pkgs.stdenv.cc.cc.lib pkgs.zlib ]}"

            echo "──────────────────────────────────────────────────"
            echo "   C++ Dev Environment Active"
            echo "   GCC:   $(g++ --version | head -n1)"
            echo "   Clang: $(clang++ --version | head -n1)"
            echo "   CMake: $(cmake --version | head -n1)"
            echo "   Pixi:  $(pixi --version)"
            echo "──────────────────────────────────────────────────"
          '';
        };
      });
    };
}
