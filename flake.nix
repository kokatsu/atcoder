{
  description = "AtCoder の D 言語の環境";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs = {nixpkgs, ...}: let
    systems = ["aarch64-darwin" "x86_64-linux"];
    forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
  in {
    devShells = forAllSystems (pkgs: let
      inherit (pkgs.stdenv.hostPlatform) isDarwin system;
      # nixpkgs に DCD がないので配布バイナリを使う。serve-d は dcd-server と直接通信する。
      dcd = let
        releases = {
          aarch64-darwin = {
            platform = "osx-aarch64";
            hash = "sha256-/uG6KhdxG/LQ8ai+SDLKpMAwjeEgcBF4HnajOBg3JuM=";
          };
          x86_64-linux = {
            platform = "linux-x86_64";
            hash = "sha256-b/PfhRF3YpSFBqQQxA6kiB1AbJvu+aNtmwbqYkeKcKg=";
          };
        };
        release = releases.${system};
      in
        pkgs.stdenvNoCC.mkDerivation rec {
          pname = "dcd";
          version = "0.19.4";
          src = pkgs.fetchurl {
            url = "https://github.com/dlang-community/DCD/releases/download/v${version}/dcd-v${version}-${release.platform}.tar.gz";
            inherit (release) hash;
          };
          sourceRoot = ".";
          installPhase = ''
            install -Dm755 -t $out/bin dcd-server dcd-client
          '';
        };
    in {
      default = pkgs.mkShellNoCC {
        packages = with pkgs; [ldc dub dformat dtools serve-d dcd];
        # LDC の既定のトリプルが Nix の cc-wrapper と食い違い、リンク時に警告が出る。
        # rdmd が呼ぶ ldmd2 は DFLAGS を読むが、ldc2 は読まない。
        env = pkgs.lib.optionalAttrs isDarwin {DFLAGS = "-mtriple=arm64-apple-darwin";};
        shellHook = ''
          export DUB_HOME="''${XDG_DATA_HOME:-$HOME/.local/share}/dub"
        '';
      };
    });
  };
}
