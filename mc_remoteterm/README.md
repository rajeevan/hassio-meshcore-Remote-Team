# RemoteTerm for MeshCore

Home Assistant add-on that wraps
[Remote-Terminal-for-MeshCore](https://github.com/jkingsman/Remote-Terminal-for-MeshCore)
(RemoteTerm) — a browser-based management UI and backend for MeshCore mesh
radios — and exposes the web interface through Home Assistant Ingress.

## Features

- Connects to a MeshCore companion radio over **TCP**.
- Web UI accessed entirely through HA Ingress (no extra ports, uses HA's
  authentication).
- SQLite database stored under `/data` so contacts, channels, and captured
  packets survive restarts/updates and are included in HA backups.
- Optional kill-switch for the bot subsystem (`meshcore_disable_bots`).

## Configuration

| Option | Type | Default | Description |
|---|---|---|---|
| `meshcore_tcp_host` | string (optional) | `""` | Hostname/IP of the MeshCore TCP companion radio. Leave blank to rely on upstream defaults. |
| `meshcore_tcp_port` | port (optional) | `5000` | TCP port of the radio. Only applied when a host is set. |
| `meshcore_disable_bots` | bool | `false` | Disable RemoteTerm's bot execution and bot configuration API entirely. |
| `log_level` | enum | `INFO` | One of `DEBUG`, `INFO`, `WARNING`, `ERROR`. |

Example configuration:

```yaml
meshcore_tcp_host: 192.168.1.100
meshcore_tcp_port: 5000
meshcore_disable_bots: true
log_level: INFO
```

## Accessing the UI

After starting the add-on, click **Open Web UI**. The interface is also
reachable from the Home Assistant left sidebar under "MeshCore" once the
add-on is running.

## Security notes

This add-on does **not** expose RemoteTerm on a host TCP port — access is
gated entirely by Home Assistant Ingress authentication. The upstream
warning that "the bots can execute arbitrary Python code" still applies to
anyone who has access to the HA UI; setting `meshcore_disable_bots: true`
removes that capability. Advanced env vars such as
`MESHCORE_BASIC_AUTH_USERNAME` / `MESHCORE_BASIC_AUTH_PASSWORD` are not
exposed by this add-on because HA Ingress already authenticates users.

## Data

The SQLite database lives at `/data/meshcore.db` inside the container.
`/data` is a per-add-on persistent volume managed by Home Assistant; it is
backed up with HA snapshots and persists across add-on updates.

## Architectures

`amd64` and `aarch64` (matching the upstream multi-arch Docker image).

## Pinned upstream version

This release pins
`docker.io/jkingsman/remoteterm-meshcore:3.12.3`. To pick up newer
upstream releases, bump `version` in `config.yaml`, the tag in `build.yaml`,
and add an entry to `CHANGELOG.md`, then rebuild the add-on.
