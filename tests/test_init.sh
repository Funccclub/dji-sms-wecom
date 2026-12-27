#!/bin/sh
# Run with a fake rc.common. Never touch rc.d or the real modem.
set -eu
. ./files/init
enabled() { [ "$links" = yes ]; }
disable() { links=no; }
config_ready() { [ "$configured" = yes ]; }
procd_open_instance() { started=yes; }
procd_set_param() { :; }
procd_close_instance() { :; }

links=yes configured=no started=no
start_service
[ "$links:$started" = no:no ]
configured=yes
start_service
[ "$links:$started" = no:no ]
links=yes
start_service
[ "$links:$started" = yes:yes ]
echo "Package startup policy: ok"
