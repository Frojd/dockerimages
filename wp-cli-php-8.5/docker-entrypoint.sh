#!/usr/bin/env bash

# check if the first argument passed in looks like a flag
if [ "$(printf %c "$1")" = '-' ]; then
  set -- /sbin/tini -- wp --allow-root "$@"
# check if the first argument passed in is wp
elif [ "$1" = 'wp' ]; then
  set -- /sbin/tini -- "$@"
# check if the first argument passed in matches a known command
# (`help` works without a WordPress install, `has-command` also finds plugin commands but needs a loadable site)
elif /bin/wp --allow-root --path=/dev/null help "$1" >/dev/null 2>&1 \
  || /bin/wp --allow-root cli has-command "$1" >/dev/null 2>&1; then
  set -- /sbin/tini -- wp --allow-root "$@"
fi

exec "$@"
