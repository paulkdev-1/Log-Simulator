#!/bin/sh
# Log Simulator: remove the program. Asks before deleting your settings and runs.
#   --keep-data     keep the data folder without asking
#   --delete-data   delete the data folder without asking
#   --no-pause      do not wait for Enter at the end
set -eu

# When started by a double-click the window would close at once, so wait for Enter.
# Skipped when not on a terminal, with --no-pause, or with LOGSIM_NOPAUSE=1.
NOPAUSE="${LOGSIM_NOPAUSE:-0}"
for a in "$@"; do [ "$a" = "--no-pause" ] && NOPAUSE=1; done
finish() {
  if [ "$NOPAUSE" != 1 ] && [ -t 0 ] && [ -t 1 ]; then
    echo
    printf 'Press Enter to close '
    read -r _answer || true
  fi
}
trap finish EXIT

case "$(uname -s)" in
  Linux) ;;
  *)
    echo "This is the Linux version of Log Simulator, and this computer is not running Linux." >&2
    echo "Nothing was removed." >&2
    echo "On Windows: unzip the file that ends in _windows.zip and use Uninstall.cmd." >&2
    exit 1 ;;
esac

BIN_DIR="${LOGSIM_BIN_DIR:-$HOME/.local/bin}"
APP_DIR="${LOGSIM_APP_DIR:-$HOME/.local/share/log-simulator}"
MENU_DIR="${LOGSIM_MENU_DIR:-$HOME/.local/share/applications}"
ICON_DIR="${LOGSIM_ICON_DIR:-$HOME/.local/share/icons/hicolor/256x256/apps}"
DATA_DIR="${LOGSIM_DATA_DIR:-$HOME/.log-simulator}"

# The desktop folder, if this computer has one.
desktop_dir() {
  if [ -n "${LOGSIM_DESKTOP_DIR:-}" ]; then echo "$LOGSIM_DESKTOP_DIR"; return; fi
  d=""
  if command -v xdg-user-dir >/dev/null 2>&1; then d=$(xdg-user-dir DESKTOP 2>/dev/null || true); fi
  if [ -z "$d" ] || [ "$d" = "$HOME" ] || [ "$d" = "$HOME/" ]; then d="$HOME/Desktop"; fi
  echo "$d"
}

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
    --no-pause) ;;
    *) echo "Unknown option: $a (use --keep-data, --delete-data or --no-pause)" >&2; exit 1 ;;
  esac
done

if command -v pgrep >/dev/null 2>&1 && pgrep -x logsimulator >/dev/null 2>&1; then
  echo "Log Simulator is running (perhaps in the background). Type logsimulator in a terminal and choose 2 (Quit) in its window, or press Close on its page and turn everything off. Then run this again." >&2
  exit 1
fi

rm -f "$BIN_DIR/logsimulator" "$MENU_DIR/log-simulator.desktop" "$ICON_DIR/log-simulator.png"
# The desktop shortcut is removed only when it starts this install.
DESK_FILE="$(desktop_dir)/log-simulator.desktop"
if [ -f "$DESK_FILE" ]; then
  if grep -qxF "Exec=$BIN_DIR/logsimulator" "$DESK_FILE"; then rm -f "$DESK_FILE"
  else echo "Left $DESK_FILE in place: it starts something else."; fi
fi
echo "Removed the program and its shortcuts."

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
