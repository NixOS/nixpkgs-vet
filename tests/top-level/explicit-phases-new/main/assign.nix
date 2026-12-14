{ stdenv }:
stdenv.mkDerivation {
  name = "foo";
  phases = [
    "unpackPhase"
    "installPhase"
  ];
}
