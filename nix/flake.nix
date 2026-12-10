{
  description = "Development tools for maintaining skills";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs =
    { nixpkgs, ... }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
      toolsFor =
        system:
        let
          pkgs = import nixpkgs { inherit system; };
        in
        {
          inherit pkgs;
          pnpm = pkgs.callPackage ./pnpm.nix { };
        };
    in
    {
      devShells = forAllSystems (
        system:
        let
          inherit (toolsFor system) pkgs pnpm;
        in
        {
          default = pkgs.mkShell {
            packages = [
              pkgs.nodejs_26
              pnpm
              pkgs.nixfmt
              pkgs.actionlint
              pkgs.shellcheck
              pkgs.zizmor
              pkgs.gh
              pkgs.gh-actions-lock
            ];
          };
        }
      );

      formatter = forAllSystems (system: (toolsFor system).pkgs.nixfmt);

      checks = forAllSystems (
        system:
        let
          inherit (toolsFor system) pkgs;
        in
        {
          nix-format = pkgs.runCommand "nix-format" { nativeBuildInputs = [ pkgs.nixfmt ]; } ''
            nixfmt --check ${./flake.nix} ${./pnpm.nix}
            touch "$out"
          '';
        }
      );
    };
}
