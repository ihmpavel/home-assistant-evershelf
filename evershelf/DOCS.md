# EverShelf

1. Start the add-on, enable **Show in sidebar** and open it.
2. Enter the pairing code from the add-on's **Log** tab.
3. For sensors, calendar and shopping list, add `https://github.com/dadaloop82/ha-evershelf`
   to HACS as a custom integration. In its setup, use the add-on's hostname (shown on
   the add-on's Info page) as `http://HOSTNAME`, and the token from EverShelf's
   **Settings → System → Security**.

All data and settings are included in Home Assistant backups. The add-on stops
briefly while it is backed up.
