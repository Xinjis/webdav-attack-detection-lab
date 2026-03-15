#!/bin/sh
set -e

USER_NAME="${WEBDAV_USER:-bob}"
USER_PASS="${WEBDAV_PASS:-password123}"

# Create htpasswd (only if missing)
if [ ! -f /usr/local/apache2/conf/.htpasswd ]; then
  htpasswd -bc /usr/local/apache2/conf/.htpasswd "$USER_NAME" "$USER_PASS"
fi

# DAV lock DB path must be writable by Apache user
mkdir -p /usr/local/apache2/var/davlock
chown -R daemon:daemon /usr/local/apache2/var/davlock
chmod -R 775 /usr/local/apache2/var/davlock

# DAV content directory must be writable by Apache user
mkdir -p /usr/local/apache2/htdocs/webdav
chown -R daemon:daemon /usr/local/apache2/htdocs/webdav
chmod -R 775 /usr/local/apache2/htdocs/webdav

httpd-foreground
