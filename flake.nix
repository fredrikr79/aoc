{
  description = "bleeding edge uiua for bleeding edge christmas coding";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    uiua = {
      url = "github:uiua-lang/uiua/";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, uiua, ... }: {
    devShells = builtins.mapAttrs (system: pkgs: {
      default = pkgs.mkShell {
        packages = [
          uiua.packages.${pkgs.stdenv.hostPlatform.system}.default
        ];
      };
    }) nixpkgs.legacyPackages;
  };
}
