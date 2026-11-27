#!/bin/bash

root=$(realpath $(dirname $0)/..)

# Remove first so stale copies owned by another user (e.g. from a rootful engine) don't
# stop us regenerating them: deleting only needs write access to the directory
rm -f $root/services/pvagw/config/pvagw.config $root/services/phoebus/config/settings.ini

echo "setting up configuration file for pva gateway"

cat $root/services/pvagw/config/pvagw.template |
  sed -e "s/172.20.255.255/$CA_BROADCAST/g" \
      -e "s/5075/$EPICS_PVA_SERVER_PORT/g" > \
      $root/services/pvagw/config/pvagw.config

echo "setting up configuration file for phoebus"

cat $root/services/phoebus/config/settings.template |
  sed -e "s/5064/$EPICS_CA_SERVER_PORT/g" \
      -e "s/5065/$EPICS_CA_REPEATER_PORT/g" \
      -e "s/5075/$EPICS_PVA_SERVER_PORT/g" > \
      $root/services/phoebus/config/settings.ini