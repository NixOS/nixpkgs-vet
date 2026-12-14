{ stdenv }:
stdenv.mkDerivation {
  name = "foo";
  dontBuild = true;
}
