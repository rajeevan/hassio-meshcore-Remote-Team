# Changelog

All notable changes to the **RemoteTerm for MeshCore** add-on are
documented here. The version on the left is this add-on's version (which
tracks the pinned upstream release).

## 3.12.3

- Initial release.
- Wraps `docker.io/jkingsman/remoteterm-meshcore:3.12.3`.
- Exposes Home Assistant add-on options:
  `meshcore_tcp_host`, `meshcore_tcp_port`, `meshcore_disable_bots`,
  and `log_level`.
- Web UI served exclusively through Home Assistant Ingress on port 8000.
- SQLite database persisted at `/data/meshcore.db` (HA-managed volume,
  included in snapshots).
