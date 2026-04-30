# MeshCore Home Assistant Add-ons

A Home Assistant add-on repository that wraps
[Remote-Terminal-for-MeshCore](https://github.com/jkingsman/Remote-Terminal-for-MeshCore)
(RemoteTerm) so you can manage your MeshCore mesh radio from Home Assistant
with one-click install, automatic backups, and Ingress-based UI access.

## Add-ons in this repository

- **[RemoteTerm for MeshCore](./mc_remoteterm)** — Browser-based management UI
  and backend for a MeshCore companion radio reachable over TCP. Web interface
  is exposed exclusively through Home Assistant Ingress.

## Installation

### Option 1: Add as a repository (recommended)

1. In Home Assistant, navigate to **Settings → Add-ons → Add-on Store**.
2. Click the three-dot menu (top right) and choose **Repositories**.
3. Add the URL of this Git repository, e.g.
   `https://github.com/rajeevan/hassio-meshcore-Remote-Team`.
4. Close the dialog. The add-ons listed above will appear under a new
   "MeshCore Home Assistant Add-ons" section.
5. Click the add-on you want, then **Install**.

### Option 2: Local install

If you are running Home Assistant OS or Supervised, you can drop the contents
of this repository into the Supervisor's `/addons` directory (commonly
accessible via the Samba or SSH add-ons):

```text
/addons/
└── MCRemoteTerm/
    ├── repository.yaml
    └── mc_remoteterm/
        └── ...
```

Then in **Settings → Add-ons → Add-on Store**, click the three-dot menu and
choose **Check for updates**. The local add-on will appear under a "Local
add-ons" heading.

## Configuration

After installing, open the add-on, go to the **Configuration** tab, and set:

- `meshcore_tcp_host` — IP/hostname of your MeshCore TCP companion radio.
  Leave blank to let RemoteTerm use its built-in defaults (e.g. for
  serial/BLE setups configured via other means).
- `meshcore_tcp_port` — TCP port of the radio (defaults to `5000`).
- `meshcore_disable_bots` — Set to `true` to disable RemoteTerm's bot
  subsystem entirely. Recommended unless you specifically need bots.
- `log_level` — One of `DEBUG`, `INFO`, `WARNING`, `ERROR`.

Start the add-on, then click **Open Web UI** to access it through Home
Assistant Ingress.

## Data persistence

The SQLite database is stored at `/data/meshcore.db` inside the add-on
container. Home Assistant maps `/data` to a per-add-on persistent volume
that is included in HA snapshots/backups, so your contacts, channels, and
captured packets survive restarts and add-on updates.

## Architectures

`amd64` and `aarch64` are supported (matching the upstream Docker image).

## License

The add-on wrapper code in this repository is provided under the MIT
license. The upstream RemoteTerm project is also MIT-licensed; see
[its repository](https://github.com/jkingsman/Remote-Terminal-for-MeshCore)
for details.
