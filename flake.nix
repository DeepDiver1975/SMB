{
  inputs = {
    nixpkgs.url = "nixpkgs/nixos-25.05";
    flakelight = {
      url = "github:nix-community/flakelight";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs = {flakelight, ...}:
    flakelight ./. {
      formatters = pkgs: {
        "*.php" = pkgs.lib.getExe pkgs.php84.packages.php-cs-fixer;
      };
      devShell.packages = pkgs: let
        php_version = "81";
        php = pkgs.pkgs."php${php_version}".buildEnv {
          extensions = {
            enabled,
            all,
          }:
            enabled
            ++ (with all; [
              dom
              simplexml
              tokenizer
              filter
            ]);
        };
      in [
        php.packages.composer
        php
      ];
    };
}
