# Odin's compilation unit is the package, not the file

By default `odin build <dir>` compiles a **package** — all `.odin` files in a directory that share the same `package` declaration, exactly one of which must contain the entry point. The `-file` flag opts out of this model to compile a single file as a self-contained one-file package, which is why it is required (not optional) when the argument is a `.odin` file rather than a directory. This is the foundation for how Odin projects are structured and how dependencies are resolved; later lessons on project layout and `collection:` imports build directly on it.

## Evidence

User inferred the rule from first principles after completing lesson 1: they noticed `-file` (not `--file`) was required and correctly hypothesized that it exists because Odin compiles directories/packages by default. Verified against `odin help build`, which states: "Compiles directory of .odin files as an executable. One must contain the program's entry point, all must be in the same package. Use `-file` to build a single file instead."

## Implications

- The project-structure lesson should introduce multi-file packages early, since the user has already internalized that a directory is the compilation boundary.
- Worth teaching `collection:` imports and the `core:` prefix as the same model scaled up — a collection is just a named directory of packages.
- The single-dash flag convention (`-file`, `-out`, `-optimize`) is Go-style; flag this so the user doesn't try `--help`-style args later.
