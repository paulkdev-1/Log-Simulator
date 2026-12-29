#!/bin/sh
# Log Simulator: remove the program. Asks before deleting your settings and runs.
#   --keep-data     keep the data folder without asking
#   --delete-data   delete the data folder without asking
set -eu

BIN_DIR="${LOGSIM_BIN_DIR:-$HOME/.local/bin}"
APP_DIR="${LOGSIM_APP_DIR:-$HOME/.local/share/log-simulator}"
MENU_DIR="${LOGSIM_MENU_DIR:-$HOME/.local/share/applications}"
DATA_DIR="${LOGSIM_DATA_DIR:-$HOME/.log-simulator}"

for d in "$APP_DIR" "$DATA_DIR"; do
  case "$d" in
    ""|/|"$HOME"|"$HOME/") echo "Refusing to remove '$d'." >&2; exit 1 ;;
  esac
done

CHOICE=ask
for a in "$@"; do
  case "$a" in
    --keep-data) CHOICE=keep ;;
    --delete-data) CHOICE=delete ;;
    *) echo "Unknown option: $a (use --keep-data or --delete-data)" >&2; exit 1 ;;
  esac
done

if command -v pgrep >/dev/null 2>&1 && pgrep -x logsimulator >/dev/null 2>&1; then
  echo "Log Simulator is running. Press Quit on its page first, then run this again." >&2
  exit 1
fi

rm -f "$BIN_DIR/logsimulator" "$MENU_DIR/log-simulator.desktop"
echo "Removed the program and its menu entry."

if [ -d "$DATA_DIR" ]; then
  if [ "$CHOICE" = ask ]; then
    if [ -t 0 ]; then
      SIZE=$(du -sh "$DATA_DIR" 2>/dev/null | cut -f1)
      printf "Delete your settings, keys and runs in %s (%s)? This cannot be undone. [y/N] " "$DATA_DIR" "$SIZE"
      read -r ANSWER || ANSWER=n
      case "$ANSWER" in y|Y|yes|YES) CHOICE=delete ;; *) CHOICE=keep ;; esac
    else
      CHOICE=keep
    fi
  fi
  if [ "$CHOICE" = delete ]; then
    rm -rf -- "$DATA_DIR"
    echo "Deleted $DATA_DIR"
  else
    echo "Kept your settings and runs in $DATA_DIR"
  fi
fi

# Last: remove the folder this script may be running from.
rm -rf -- "$APP_DIR"
echo "Log Simulator is uninstalled."
