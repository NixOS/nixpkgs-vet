{ stdenv, phases }:
stdenv.mkDerivation {
  name = "foo";
  inherit phases;
}
