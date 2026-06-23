# Example route-guard config for an app that stores network preferences in INI.
#
# Copy this to ~/.config/route-guard/config.sh and edit the app/config names.

APP_NAME="ExampleApp"
PROCESS_NAME="exampleapp"
CONFIG_FILE="$HOME/.config/example-app/preferences.ini"
LOG_FILE="$HOME/Library/Logs/route-guard.log"

# On macOS, most consumer VPN apps expose the active tunnel as utunN.
TUNNEL_PATTERN="utun*"

# If the default route is not the VPN tunnel, stop the app.
STOP_ON_BAD_ROUTE=1

# Format: "Section:Key=value"
# Values may contain {{iface}} and {{ip}}.
SETTINGS=(
  'Network:BindInterface={{iface}}'
  'Network:BindAddress={{ip}}'
  'Network:UseRouterPortMapping=false'
)
