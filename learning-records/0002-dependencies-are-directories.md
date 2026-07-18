# Odin dependencies are just directories, resolved at compile time

There is no package registry, manifest file, or lockfile. A "dependency" is source code on disk; you make it importable by either (a) a relative import path if it's inside your project tree, or (b) registering a named collection with `-collection:name=/path` at compile time, which makes `import "name:pkg"` resolve to `/path/pkg`. `core:` and `vendor:` are not special-cased by the language — they're just collections the compiler registers by default, pointing at directories shipped next to the `odin` binary.

## Evidence

Verified end-to-end: built a package `greeter` under an arbitrary directory, compiled a separate project against it with `odin build proj2 -collection:shared=/tmp/odin-test/shared_libs`, imported it as `import "shared:greeter"`, and called `greeter.Greet("World")` successfully with no manifest anywhere.

## Implications

- Version pinning is whatever mechanism you use to freeze the source — typically a `git submodule` commit SHA, or a plain vendored copy. This is the vendoring model, made official instead of ad hoc, not a "worse npm."
- `-collection:` flags for a real project usually live in a build script (`build.sh`) rather than being typed by hand, since there's no manifest to read them from automatically.
- The `core:`/`vendor:` prefix is not magic syntax — it's the exact same mechanism a project's own `-collection:` flags use. Understanding one means understanding both.
- Package visibility (`@(private)`, `@(private="file")`) is enforced by the compiler, not a naming convention — verified the compiler rejects access to a non-exported symbol from outside its package.
