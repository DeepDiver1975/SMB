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
      vendorHash = "sha256-t9qVcbDtoT0rnIxR0wA6iNE7FRmeLhIvaIgctiYgHxw=";
      phpExtensions = all: with all; [smbclient krb5];
      testDependencies = pkgs: with pkgs; [samba];
    };
}
