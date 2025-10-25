{
  inputs = {
    nixpkgs.url = "nixpkgs/nixos-25.05";
    flakelight-php = {
      url = "git+https://codeberg.org/icewind/flakelight-php.git";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs = {flakelight-php, ...}:
    flakelight-php ./. {
      vendorHash = "sha256-biMQm0+JPJxnxlnvZMpVNhd3s/KPno8LQ/kL8D5xrHU=";
      phpExtensions = all: with all; [smbclient krb5];
    };
}
