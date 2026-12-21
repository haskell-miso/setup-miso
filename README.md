# ⚙️ 🍜 setup-miso

A GitHub Action that installs [miso](https://github.com/haskell-miso/cli) (the
command line tool for [miso](https://haskell-miso.org) apps: MicroHs,
MicroCabal, and miso) from a release, and builds and tests the project of
`miso.yml`.

```yaml
jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v5
      - uses: haskell-miso/setup-miso@v1    # miso build, then miso test
```

| input | default | |
|---|---|---|
| `version` | `latest` | the release to install, such as `v0.1.0` |
| `working-directory` | `.` | the directory of `miso.yml` |
| `build` | `true` | run `miso build` (`false`: only install miso) |
| `lint` | `false` | run `miso lint` before the build |
| `test` | `auto` | after the build: `auto` runs `miso test` when `miso.yml` has a `tests:` section, `true` always runs it, `false` runs nothing, and anything else is a shell command (such as `miso test spec -- --fast`) |
| `emscripten` | `auto` | set up emscripten: `auto` (the newest release, when `miso.yml` has a `browser` or `browser_js` target), `latest`, `none`, or a version |
| `cache` | `true` | cache the installed packages and browser runtimes (keyed on `miso.yml` and `miso.lock`), and emscripten (in `.emsdk-cache` in the workspace, keyed on its version) |

It puts `miso` on the `PATH` for the later steps, and sets `MISO_HOME`; its
outputs are `version` and `miso-home`.  It runs on Linux and macOS (on
Windows, run `install.sh` in an MSYS2 shell).

## emscripten alone

`haskell-miso/setup-miso/emscripten` sets up emscripten as `setup-miso` does
for a browser target: the newest release, with
[setup-emsdk](https://github.com/mymindstorm/setup-emsdk), cached.  It is for
a job that has `miso` another way, such as the CI of
[haskell-miso/cli](https://github.com/haskell-miso/cli), which tests the
`miso` it builds with the emscripten its users get:

```yaml
      - uses: haskell-miso/setup-miso/emscripten@v1
      - run: emcc --version
```

| input | default | |
|---|---|---|
| `version` | `latest` | the emscripten version: `latest` is the newest release now |
| `cache` | `true` | cache emscripten (in `.emsdk-cache` in the workspace, keyed on its version) |

Its output `version` is the emscripten version it set up.

## Releases

A release is a tag `vX.Y.Z`.  Pushing it runs the `release` workflow: once the
tests pass at the tag, it makes the GitHub release (its notes generated) and
moves the major tag `vX` to it, so `@v1` gets it.

```bash
git tag v1.1.0 && git push origin v1.1.0
```

GitHub's API cannot list a release on the Marketplace.  To list it, edit the
release on GitHub and tick "Publish this Action to the GitHub Marketplace".

