# RemoteTerm for MeshCore — Documentation

This is the in-add-on documentation rendered by Home Assistant in the
**Documentation** tab. For a high-level overview see
[README.md](README.md).

## Prerequisites

- A Home Assistant installation that supports add-ons (HA OS or
  Supervised).
- A MeshCore radio reachable from your Home Assistant host over **TCP**.
  This add-on does not pass through USB serial devices or Bluetooth — if
  you need serial or BLE transport, run RemoteTerm natively per its
  upstream README.

## Step-by-step setup

1. Install the **RemoteTerm for MeshCore** add-on from this repository.
2. Open the add-on and go to the **Configuration** tab.
3. Set `meshcore_tcp_host` to your radio's IP address or hostname.
4. (Optional) Adjust `meshcore_tcp_port` if your radio uses a non-default
   port. The default is `5000`.
5. (Recommended) Set `meshcore_disable_bots: true` unless you actively use
   the bot subsystem. Bots execute arbitrary Python code; disabling them
   reduces the attack surface should the HA UI ever be exposed.
6. Save and **Start** the add-on.
7. Click **Open Web UI** to launch RemoteTerm through HA Ingress.

## Options reference

### `meshcore_tcp_host` (string, optional)

Hostname or IP of the TCP companion radio. When set, this is exported as
`MESHCORE_TCP_HOST` for the upstream app. When blank, no transport env
var is exported and the upstream app uses its built-in defaults
(auto-detect serial). For a TCP-only HA setup you should always set
this.

### `meshcore_tcp_port` (port, optional, default `5000`)

TCP port of the radio. Only applied when `meshcore_tcp_host` is set, to
avoid accidentally activating TCP transport when the user hasn't
specified a host.

### `meshcore_disable_bots` (bool, default `false`)

When `true`, exports `MESHCORE_DISABLE_BOTS=true`, which prevents all
bot execution and blocks bot configuration changes via the upstream API.

### `log_level` (enum, default `INFO`)

Controls upstream app log verbosity via `MESHCORE_LOG_LEVEL`. One of
`DEBUG`, `INFO`, `WARNING`, `ERROR`.

## Where data is stored

The add-on sets `MESHCORE_DATABASE_PATH=/data/meshcore.db`. Home
Assistant maps `/data` to a persistent per-add-on volume that is
included in HA snapshots/backups. Uninstalling the add-on removes this
volume — take a backup first if you want to keep your data.

The runtime user-options file `/data/options.json` is written by Home
Assistant each time the add-on starts; do not edit it manually, change
options through the **Configuration** tab instead.

## Networking

The add-on does not request `host_network` and does not expose any TCP
ports on the host. The web UI is reachable only through Ingress, which
is already authenticated by Home Assistant.

The add-on uses the default add-on network, which can reach hosts on
your LAN. Make sure your MeshCore radio is reachable from the Home
Assistant host at the host/port you configured.

## Updating

This add-on pins a specific upstream release tag for reproducibility.
When a new RemoteTerm release lands and you want to upgrade, edit
`config.yaml` (`version:`) and `build.yaml` (`build_from:` tags) to the
new tag, add a `CHANGELOG.md` entry, and rebuild.

## Troubleshooting

- **"Open Web UI" loads but the page is blank or 404.** Check the
  add-on log. If you see `MESHCORE_*` errors related to multiple
  transports being configured, clear any stale env vars and ensure
  `meshcore_tcp_host` is the only transport you have set. The upstream
  app refuses to start if more than one transport is configured.
- **The page loads but API calls fail.** Make sure the add-on is fully
  started (the upstream app takes a few seconds to come up after
  `uvicorn` starts). Tail the add-on log to confirm there are no
  Python tracebacks.
- **Backup contains no data.** HA backs up `/data` automatically; if
  the database file is missing, ensure the add-on has been started at
  least once, which creates `/data/meshcore.db`.

## Limitations

- TCP transport only. Serial / BLE transports require host device
  passthrough that this add-on does not request.
- Advanced upstream env vars (`MESHCORE_BASIC_AUTH_*`, MQTT broker
  config, etc.) are not currently exposed by this add-on. They can be
  configured from inside the RemoteTerm UI itself or via a fork of this
  add-on if needed.

## Upstream resources

- [Upstream README](https://github.com/jkingsman/Remote-Terminal-for-MeshCore/blob/main/README.md)
- [Upstream advanced README](https://github.com/jkingsman/Remote-Terminal-for-MeshCore/blob/main/README_ADVANCED.md)
- [Upstream HA / MQTT integration guide](https://github.com/jkingsman/Remote-Terminal-for-MeshCore/blob/main/README_HA.md)
