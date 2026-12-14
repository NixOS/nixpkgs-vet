use std::fmt;

use derive_new::new;
use indoc::writedoc;

use crate::location::Location;

#[derive(Clone, Debug, new)]
pub struct NixFileSetsExplicitPhases {
    location: Location,
}

impl fmt::Display for NixFileSetsExplicitPhases {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        let Self { location } = self;
        writedoc!(
            f,
            "
            - {}: line {}, column {} sets `phases` explicitly.
              This silently skips phases such as `fixupPhase` and those added by setup hooks.
              Use `dontUnpack`, `dontConfigure`, `dontBuild`, etc. to skip individual phases instead.
            ",
            location.file,
            location.line,
            location.column,
        )
    }
}
