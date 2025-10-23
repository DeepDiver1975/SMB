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
      devShell.packages = pkgs: [
        pkgs.php84.packages.composer
        pkgs.php84
      ];
    };
}
