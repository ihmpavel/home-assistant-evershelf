FROM ghcr.io/dadaloop82/evershelf:2.7.2

ARG BUILD_VERSION=dev
LABEL io.hass.type="addon" io.hass.version="${BUILD_VERSION}"

# Keep settings in persistent storage.
ENV EVERSHELF_ENV_FILE=/var/www/html/data/.env

# HA's storage mount hides the files EverShelf ships in data/, so keep a copy.
RUN cp -a /var/www/html/data /opt/evershelf-seed

COPY patch-czk.php /tmp/patch-czk.php
RUN php /tmp/patch-czk.php && rm /tmp/patch-czk.php

COPY run.sh /run.sh
RUN chmod 0755 /run.sh

ENTRYPOINT ["/run.sh"]
# Setting ENTRYPOINT clears the upstream CMD, so repeat it.
CMD ["sh", "-c", "cron -f -L 15 & exec apache2-foreground"]
