# EverShelf

## First start

1. Start the add-on, enable **Show in sidebar** and open it.
2. EverShelf shows **Pair this device** and asks for a pairing code.
3. Go back to the add-on's **Log** tab, refresh it and find the newest line like this:

   ```
   API pairing code {"event":"api_pairing_code","code":"a1b2c3d4","ttl_seconds":1800}
   ```

4. Enter the value after `"code":` without the quotes (here `a1b2c3d4`) and select **Pair**.

Codes expire after 30 minutes. If yours has expired, reload EverShelf and refresh the
log to get a new one. Once one device is paired, it also shows the code for other
devices under **Settings → System → Security**.

Don't share your pairing code or token. Remove them before posting logs.

## Sensors, calendar and shopping list

These come from a separate integration, which requires [HACS](https://hacs.xyz).

1. In HACS, open **⋮ → Custom repositories** and add
   `https://github.com/dadaloop82/ha-evershelf` with type **Integration**.
2. Download it and restart Home Assistant.
3. Go to **Settings → Devices & services → Add integration → EverShelf**.
4. For the URL, enter `http://242a46b1-evershelf`. If that doesn't work, use the hostname
   on the add-on's **Info** page.
5. For the token, open EverShelf's **Settings** and use **Copy** in the **Access token** box
   at the top of the page. This is not the pairing code.

## Backups

All data and settings are included in Home Assistant backups. The add-on stops briefly
while it is backed up.

## Troubleshooting

- **Install fails with `401 unauthorized`:** the container image is not public. If you
  run your own fork, make its package public on GitHub.
- **The phone camera doesn't open:** browsers usually require Home Assistant to be opened
  over `https://` for live camera scanning.
