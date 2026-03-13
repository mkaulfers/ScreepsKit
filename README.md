# ScreepsKit

`ScreepsKit` is the reusable Swift package behind `screeps-swift-starter`.

It contains the non-user-facing internals needed to write Screeps bots in Swift and compile them to WebAssembly:

- typed Swift wrappers for the Screeps API
- JavaScriptKit interop helpers
- the runtime glue that exposes the Swift tick loop to the JS bootstrap
- generated bindings derived from `@types/screeps`
- the canonical Screeps bootstrap asset consumed by the starter

## What Belongs Here

This repository is for package maintainers, not normal starter users. It owns:

- `Sources/ScreepsKit/API/`
- `Sources/ScreepsKit/Generated/`
- `Sources/ScreepsKit/Interop/`
- `Sources/ScreepsKit/Runtime/`
- `Tests/ScreepsKitTests/`
- `Scripts/generate-bindings.mjs`
- `Scripts/bootstrap/main.js`

The starter repository should depend on this package and keep only:

- user bot code
- starter-specific build/upload/watch scripts
- starter docs and template files

## Development

Install maintenance dependencies:

```bash
npm install
swift package resolve
```

Regenerate bindings from `@types/screeps`:

```bash
npm run generate-bindings
```

Check that generated bindings are current:

```bash
npm run lint
```

Run package tests:

```bash
swift test
```

## Versioning

The starter should consume this package via a tagged SwiftPM release. Keep generated bindings checked into the repository so starter users do not need to run codegen themselves.

## Runtime Asset

The Screeps JS bootstrap is stored at `Scripts/bootstrap/main.js`. The starter copies that file into its `dist/` output and pairs it with the compiled `ScreepsSwift.wasm` module plus the JavaScriptKit JS runtime.

## License

MIT. See `LICENSE`.
