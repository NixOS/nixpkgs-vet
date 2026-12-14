{ stdenv }:
stdenv.mkDerivation {
  name = "foo-1.1";
  phases = [
    "installPhase"
    "fixupPhase"
  ];
}
