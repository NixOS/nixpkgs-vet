{ stdenv, lib }:
let
  # Let bindings don't become derivation attributes
  phases = lib.composeManyExtensions [ ];
in
stdenv.mkDerivation {
  name = "foo";
  dontUnpack = true;
  dontBuild = true;
  # Only top-level `phases` attributes are relevant
  passthru.phases = phases;
  meta = {
    inherit (phases) description;
  };
}
