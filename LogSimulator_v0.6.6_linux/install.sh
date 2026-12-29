#!/bin/sh
# Log Simulator: install for the current user. No administrator (root) rights needed.
set -eu

HERE=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
BIN_DIR="${LOGSIM_BIN_DIR:-$HOME/.local/bin}"
APP_DIR="${LOGSIM_APP_DIR:-$HOME/.local/share/log-simulator}"
MENU_DIR="${LOGSIM_MENU_DIR:-$HOME/.local/share/applications}"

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
  echo "Log Simulator is running. Press Quit on its page first, then run this again." >&2
  exit 1
fi

mkdir -p "$BIN_DIR" "$APP_DIR" "$MENU_DIR"
cp "$HERE/logsimulator" "$BIN_DIR/logsimulator"
chmod 755 "$BIN_DIR/logsimulator"
for f in README.txt LICENSE.txt uninstall.sh; do
  [ -f "$HERE/$f" ] && cp "$HERE/$f" "$APP_DIR/$f"
done
[ -f "$APP_DIR/uninstall.sh" ] && chmod 755 "$APP_DIR/uninstall.sh"

cat > "$MENU_DIR/log-simulator.desktop" <<DESKTOP
[Desktop Entry]
Type=Application
Name=Log Simulator
Comment=Makes simulated security logs for lab and training use
Exec=$BIN_DIR/logsimulator
Terminal=true
Categories=Development;Utility;
DESKTOP

echo "Log Simulator is installed."
echo "  Program:    $BIN_DIR/logsimulator"
echo "  Menu entry: $MENU_DIR/log-simulator.desktop"
echo "  Uninstall:  sh $APP_DIR/uninstall.sh"
echo
echo "Start it from the applications menu, or run:  $BIN_DIR/logsimulator"
case ":$PATH:" in
  *":$BIN_DIR:"*) ;;
  *) echo "Note: $BIN_DIR is not on your PATH, so typing just 'logsimulator' will not find it. Use the full path above." ;;
esac
echo "Its settings and runs will be kept in $HOME/.log-simulator"
