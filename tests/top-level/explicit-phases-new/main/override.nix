{ foo }:
foo.overrideAttrs (old: {
  phases = [ "installPhase" ];
})
