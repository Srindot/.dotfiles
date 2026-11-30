#!/bin/bash
# Usage: HOTSPOT_PASS=... ./create_hotspot.sh [ssid] [iface]
: "${HOTSPOT_PASS:?set HOTSPOT_PASS}"
nmcli dev wifi hotspot ifname "${2:-wlan0}" ssid "${1:-stimp}" password "$HOTSPOT_PASS"
nmcli dev wifi show-password
