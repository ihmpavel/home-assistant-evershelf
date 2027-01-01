# EverShelf for Home Assistant

Unofficial Home Assistant add-on for [EverShelf](https://github.com/dadaloop82/EverShelf).

## Install

There are two parts. The add-on runs EverShelf. The integration is optional and adds
its sensors, expiry calendar and shopping list to Home Assistant.

### 1. Add-on

[![Add the add-on repository](https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg)](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2Fihmpavel%2Fhome-assistant-evershelf)

Or add `https://github.com/ihmpavel/home-assistant-evershelf` in the add-on store under
**⋮ → Repositories**. Install EverShelf, start it, enable **Show in sidebar** and open it.

It asks for a pairing code. Find it in the add-on's **Log** tab, on the newest line
containing `API pairing code`. See [First start](evershelf/DOCS.md#first-start).

### 2. Integration (requires [HACS](https://hacs.xyz))

[![Open the integration in HACS](https://my.home-assistant.io/badges/hacs_repository.svg)](https://my.home-assistant.io/redirect/hacs_repository/?owner=dadaloop82&repository=ha-evershelf&category=integration)

Or add [dadaloop82/ha-evershelf](https://github.com/dadaloop82/ha-evershelf) in HACS under
**⋮ → Custom repositories**, type **Integration**.

1. Download it and restart Home Assistant.
2. Go to **Settings → Devices & services → Add integration → EverShelf**.
3. For the URL, enter `http://242a46b1-evershelf`. If that doesn't work, use the hostname on
   the add-on's **Info** page.
4. For the token, open EverShelf's **Settings** and use **Copy** in the **Access token** box
   at the top of the page. This is not the pairing code.

The integration is maintained by EverShelf's author and gets its updates through HACS.

## Changes to EverShelf

The add-on adds Czech koruna (CZK, Kč) and Czechia to EverShelf's price settings. See
[patch-czk.php](evershelf/patch-czk.php). Everything else is unmodified.

## Releases

`.github/workflows/release.yml` runs daily and on changes to `evershelf/`. It:

1. finds the newest EverShelf release that is at least 2 days old
2. builds the image and runs `scripts/smoke-test.sh`
3. publishes the image, then commits the new version and creates a GitHub release

Nothing is published if the tests fail. Major versions (such as 2.x to 3.x) make the
run fail until you start it manually with **allow_major**.

To release a change to the add-on itself, add a fourth number to `version` in
`evershelf/config.yaml`, for example `2.7.2.1`.
