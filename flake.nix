{
  inputs = {
    nixpkgs.url = "nixpkgs/nixos-26.05";
    flakelight-php = {
      url = "git+https://codeberg.org/icewind/flakelight-php.git";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs = {flakelight-php, ...}:
    flakelight-php ./. {
      vendorHash = "sha256-Pj19ClD0+4ONc0i3CJQ3GroaSc/039CixNuTjhXIQy4=";
      phpExtensions = all: with all; [smbclient krb5];
      testDependencies = pkgs: with pkgs; [samba];
    };
}
