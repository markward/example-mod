# Example Mod

A placeholder mod for testing a mod catalogue built with OpenModCatalogue. It
contains no real game content.

## What makes this repository listable

1. It is public and carries the catalogue's topic.
2. Its latest published release has exactly one asset whose name ends in
   `.mod.zip`.
3. That zip has `mod-manifest.json` at its root (not inside a folder).
4. The manifest is valid.

## Files

- `mod-manifest.json`: describes the mod and the items it provides.
- `content/`: the mod's files. Placeholder only.
- `build.sh`: builds `dist/example-mod-<version>.mod.zip`.

## Publishing a release

Replace `<topic>` with the topic your catalogue searches for.

```sh
./build.sh
gh repo create example-mod --public --source . --push
gh repo edit --add-topic <topic>
gh release create v1.0.0 dist/example-mod-1.0.0.mod.zip --title "1.0.0" --notes "First release"
```

For a later version, change `version` in `mod-manifest.json`, run `./build.sh`
again and create a new release with the new zip.

The catalogue picks the mod up on its next build. If it does not appear in
`index.json`, look for this repository in the catalogue's `unlisted.json`,
which gives the reason.
