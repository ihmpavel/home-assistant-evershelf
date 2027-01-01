#!/bin/sh
set -eu
# Restore shipped lookup tables and the .htaccess that blocks web access to data/.
cp -a /opt/evershelf-seed/. /var/www/html/data/
# Cron does not inherit EVERSHELF_ENV_FILE, so link the default location too.
ln -sf "$EVERSHELF_ENV_FILE" /var/www/html/.env
exec evershelf-entrypoint.sh "$@"
