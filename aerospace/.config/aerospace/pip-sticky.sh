#!/bin/bash
# Workaround for sticky PiP windows in AeroSpace
# Moves all PiP windows to the currently focused workspace on every workspace change

aerospace list-windows --all --format '%{window-id}|%{window-title}' | \
  grep -iE 'picture[ -]in[ -]picture' | \
  cut -d'|' -f1 | \
  while read -r wid; do
    aerospace move-node-to-workspace --window-id "$wid" "$AEROSPACE_FOCUSED_WORKSPACE" 2>/dev/null
  done
