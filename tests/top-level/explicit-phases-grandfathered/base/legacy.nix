{ stdenv }:
stdenv.mkDerivation {
  name = "foo";
  phases = [ "installPhase" ];
}
