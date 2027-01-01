# EverShelf for Home Assistant

Unofficial Home Assistant add-on for [EverShelf](https://github.com/dadaloop82/EverShelf).

**Install:** add this repository's URL in the add-on store under **⋮ → Repositories**,
then install EverShelf. See [the docs](evershelf/DOCS.md).

## Releases

`.github/workflows/release.yml` runs daily and on changes to `evershelf/`. It:

1. finds the newest EverShelf release that is at least 2 days old
2. builds the image and runs `scripts/smoke-test.sh`
3. publishes the image, then commits the new version and creates a GitHub release

Nothing is published if the tests fail. Major versions (such as 2.x to 3.x) make the
run fail until you start it manually with **allow_major**.

To release a change to the add-on itself, add a fourth number to `version` in
`evershelf/config.yaml`, for example `2.7.2.1`.
