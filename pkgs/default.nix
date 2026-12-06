{ pkgs, system }:

{
  paperless-gpt = pkgs.callPackage ./paperless-gpt.nix { };
  traggo = pkgs.callPackage ./traggo.nix { };
}
