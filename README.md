# route-guard

Keep one app behind a VPN route.

Some apps let you choose a network interface. On macOS, VPNs usually show up as
`utunN`, but the number can change after reconnects. `route-guard` checks the
current route, writes the fresh interface into the app's config, then opens the
app.

This is for INI-backed apps. INI is the plain config-file style that looks like
this:

```ini
[Network]
BindInterface=utun4
BindAddress=10.2.0.2
```

## Install

```sh
install -m 755 bin/route-guard ~/.local/bin/route-guard
mkdir -p ~/.config/route-guard
cp examples/ini-backed-app.config.sh ~/.config/route-guard/config.sh
```

Edit the config:

```sh
APP_NAME="ExampleApp"
PROCESS_NAME="exampleapp"
CONFIG_FILE="$HOME/.config/example-app/preferences.ini"
TUNNEL_PATTERN="utun*"
STOP_ON_BAD_ROUTE=1

SETTINGS=(
  'Network:BindInterface={{iface}}'
  'Network:BindAddress={{ip}}'
  'Network:UseRouterPortMapping=false'
)
```

Check without writing:

```sh
route-guard ~/.config/route-guard/config.sh check
```

Patch and open:

```sh
route-guard ~/.config/route-guard/config.sh launch
```

## Quiet Background Check

Copy `launchd/com.example.route-guard.plist` into `~/Library/LaunchAgents/`,
replace `/Users/YOU`, then load it:

```sh
plutil -lint ~/Library/LaunchAgents/com.example.route-guard.plist
launchctl bootstrap "gui/$(id -u)" ~/Library/LaunchAgents/com.example.route-guard.plist
```

The plist runs every five minutes in `no-launch` mode. It does not open the app.
It only checks the route and stops the app if the VPN is no longer the route.

For daily use, make a tiny launcher:

```sh
#!/usr/bin/env bash
exec "$HOME/.local/bin/route-guard" "$HOME/.config/route-guard/config.sh" launch
```
