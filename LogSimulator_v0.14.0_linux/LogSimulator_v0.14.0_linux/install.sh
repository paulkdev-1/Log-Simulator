#!/bin/sh
# Log Simulator: install for the current user. No administrator (root) rights needed.
#   --desktop      put a shortcut on the desktop without asking
#   --no-desktop   do not, without asking
#   --no-pause     do not wait for Enter at the end
set -eu

# When started by a double-click the window would close at once, so wait for Enter.
# Skipped when not on a terminal, with --no-pause, or with LOGSIM_NOPAUSE=1.
NOPAUSE="${LOGSIM_NOPAUSE:-0}"
DESKTOP=ask
for a in "$@"; do
  case "$a" in
    --no-pause) NOPAUSE=1 ;;
    --desktop) DESKTOP=yes ;;
    --no-desktop) DESKTOP=no ;;
    *) echo "Unknown option: $a (use --desktop, --no-desktop or --no-pause)" >&2; exit 1 ;;
  esac
done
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
    echo "Nothing was installed." >&2
    echo "On Windows: unzip the file that ends in _windows.zip and double-click Install.cmd." >&2
    exit 1 ;;
esac

HERE=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)
BIN_DIR="${LOGSIM_BIN_DIR:-$HOME/.local/bin}"
APP_DIR="${LOGSIM_APP_DIR:-$HOME/.local/share/log-simulator}"
MENU_DIR="${LOGSIM_MENU_DIR:-$HOME/.local/share/applications}"
ICON_DIR="${LOGSIM_ICON_DIR:-$HOME/.local/share/icons/hicolor/256x256/apps}"

# The desktop folder, if this computer has one.
desktop_dir() {
  if [ -n "${LOGSIM_DESKTOP_DIR:-}" ]; then echo "$LOGSIM_DESKTOP_DIR"; return; fi
  d=""
  if command -v xdg-user-dir >/dev/null 2>&1; then d=$(xdg-user-dir DESKTOP 2>/dev/null || true); fi
  if [ -z "$d" ] || [ "$d" = "$HOME" ] || [ "$d" = "$HOME/" ]; then d="$HOME/Desktop"; fi
  echo "$d"
}

if [ "$(id -u)" = "0" ]; then
  echo "Do not run this as root. Log Simulator installs for one user and needs no special rights." >&2
  exit 1
fi
if [ ! -f "$HERE/logsimulator" ]; then
  echo "Cannot find the 'logsimulator' program next to this script." >&2
  exit 1
fi
case "$(uname -m)" in
  x86_64|amd64) ;;
  *) echo "This build is for 64-bit Intel/AMD computers. This computer is: $(uname -m)" >&2; exit 1 ;;
esac
if command -v pgrep >/dev/null 2>&1 && pgrep -x logsimulator >/dev/null 2>&1; then
  echo "Log Simulator is running (perhaps in the background). Type logsimulator in a terminal and choose 2 (Quit) in its window, or press Close on its page and turn everything off. Then run this again." >&2
  exit 1
fi

echo "Installing Log Simulator..."
mkdir -p "$BIN_DIR" "$APP_DIR" "$MENU_DIR"
cp "$HERE/logsimulator" "$BIN_DIR/logsimulator"
chmod 755 "$BIN_DIR/logsimulator"
for f in README.txt LICENSE.txt uninstall.sh; do
  [ -f "$HERE/$f" ] && cp "$HERE/$f" "$APP_DIR/$f"
done
[ -f "$APP_DIR/uninstall.sh" ] && chmod 755 "$APP_DIR/uninstall.sh"
ICON_LINE=""
if [ -f "$HERE/log-simulator.png" ]; then
  mkdir -p "$ICON_DIR"
  cp "$HERE/log-simulator.png" "$ICON_DIR/log-simulator.png"
  ICON_LINE="Icon=$ICON_DIR/log-simulator.png"
fi

cat > "$MENU_DIR/log-simulator.desktop" <<DESKTOP
[Desktop Entry]
Type=Application
Name=Log Simulator
Comment=Makes simulated security logs for lab and training use
Exec=$BIN_DIR/logsimulator
Terminal=true
$ICON_LINE
Categories=Development;
DESKTOP

# Desktop shortcut: asked on a terminal; without one, none is made unless --desktop.
DESK_DIR=$(desktop_dir)
DESK_FILE=""
if [ "$DESKTOP" = ask ]; then
  if [ -t 0 ] && [ -d "$DESK_DIR" ]; then
    printf "Put a shortcut on the desktop as well? [Y/n] "
    read -r ANSWER || ANSWER=n
    case "$ANSWER" in n|N|no|NO|No) DESKTOP=no ;; *) DESKTOP=yes ;; esac
  else
    DESKTOP=no
  fi
fi
if [ "$DESKTOP" = yes ]; then
  if [ -d "$DESK_DIR" ]; then
    DESK_FILE="$DESK_DIR/log-simulator.desktop"
    cp "$MENU_DIR/log-simulator.desktop" "$DESK_FILE"
    chmod 755 "$DESK_FILE"
    # Some desktops only start a desktop shortcut that is marked as trusted.
    if command -v gio >/dev/null 2>&1; then gio set "$DESK_FILE" metadata::trusted true >/dev/null 2>&1 || true; fi
  else
    echo "No desktop folder found ($DESK_DIR), so no desktop shortcut was made."
  fi
fi

echo "Log Simulator is installed."
echo "  Program:    $BIN_DIR/logsimulator"
echo "  Menu entry: $MENU_DIR/log-simulator.desktop"
if [ -n "$DESK_FILE" ]; then
  echo "  Desktop:    $DESK_FILE"
  echo "              (if the desktop will not start it, right-click it and choose Allow Launching)"
else
  echo "  Desktop:    no shortcut"
fi
echo "  Uninstall:  sh $APP_DIR/uninstall.sh"
echo
echo "Start it from the applications menu, or run:  $BIN_DIR/logsimulator"
case ":$PATH:" in
  *":$BIN_DIR:"*) ;;
  *) echo "Note: typing just 'logsimulator' may not work until you log out and in again. Until then use the full path above." ;;
esac
echo "Its settings and runs will be kept in $HOME/.log-simulator"
