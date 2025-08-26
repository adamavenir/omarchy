#!/bin/bash

# Fix for Broadcom BCM4360 WiFi on MacBooks
# The BCM4360 chip (PCI ID 14e4:43a0) has problematic firmware features
# that cause connection failures with "Operation failed" errors in iwctl.
# This fix disables those features to restore WiFi functionality.
# See: https://github.com/basecamp/omarchy/issues/1022

# Only apply if the specific chip is detected and the module exists
if lspci 2>/dev/null | grep -q "14e4:43a0" && modinfo brcmfmac &>/dev/null; then
  echo "Detected Broadcom BCM4360 WiFi chip, applying compatibility fix..."
  echo "options brcmfmac feature_disable=0x82000" | sudo tee /etc/modprobe.d/broadcom-macbook-wifi.conf >/dev/null
fi
