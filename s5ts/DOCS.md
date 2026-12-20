# S5Tunnel Server Documentation

> 📖 **中文文档**: [DOCS.zh.md on GitHub](https://github.com/eoasmxd/ha-addons/blob/main/s5ts/DOCS.zh.md)

An encrypted proxy tunnel server for accessing your Home Assistant instance and local network services without exposing internal ports to the public internet.

> **Prerequisites**: Connect using **S5Tunnel Client** (desktop or Android app). For client setup, PAC routing rules, and single-port SNI multiplexing guides, see [S5Tunnel on GitHub](https://github.com/eoasmxd/s5tunnel).

### Quick Start

1. Go to the **Configuration** tab of the **S5Tunnel Server** app.
2. Adjust the server settings as needed:
   - **`bind_addr`**: IP address to listen on (default: `0.0.0.0`).
   - **`bind_port`**: Listening port (default: `3017`).
   - **`bind_sni`**: SNI hostnames matched by the server tunnel itself (optional, comma-separated, supports `*.example.com`; leave empty for fallback).
   - **`token`**: Authentication password required for clients (change the default `12345678` to a strong token before exposing publicly).
   - **`tls_cert_file`**: Optional TLS certificate path. Leave both certificate and key empty to auto-generate an in-memory self-signed certificate. Relative paths resolve under `/ssl/`.
   - **`tls_key_file`**: Optional TLS private key path. Must be configured together with `tls_cert_file` (or both left empty). Relative paths resolve under `/ssl/`.
   - **`pac_proxy`**: Optional list of targets routed through the tunnel. Enter one IPv4 address, IPv4 CIDR, or domain per item (IPv6 is not supported). Example: `192.168.1.0/24`, `home.arpa`, `lan`.
   - **`pac_direct`**: Optional list of targets always connected directly, taking higher priority than `pac_proxy`. Enter one IPv4 address, IPv4 CIDR, or domain per item. Note: if both `pac_proxy` and `pac_direct` are empty, the server will not distribute PAC rules.
   - **`forwards`**: Optional list of static SNI forwarding rules sharing the server listening port.
     - `name`: Unique rule name.
     - `enabled`: Whether to enable this rule (default: `true`).
     - `bind_sni`: SNI hostnames to match (optional, comma-separated, supports `*.example.com`; leave empty for fallback).
     - `target_addr`: Target IP or domain (required).
     - `target_port`: Target service port (required).
3. Click **Save** and start the app.

---

### Home Assistant Integration Tips

- **Using Certificates from ACME Nano**: This app mounts `/ssl` as read-only (`ssl:ro`). If you issue certificates with **ACME Nano** (or another certificate add-on writing to `/ssl/`), simply enter relative filenames such as `fullchain.pem` and `privkey.pem` in `tls_cert_file` and `tls_key_file`.
- **Behind CGNAT (Pairing with L4Tunnel Client on the Same Host)**: Because **S5Tunnel Server** runs with `host_network: true` while **L4Tunnel Client** runs on the default bridge network, keep `bind_addr` set to `0.0.0.0`. In **L4Tunnel Client**'s `tunnels` list, set `local_ip` to your Home Assistant host's LAN IP (rather than `127.0.0.1`) and `local_port` to `bind_port` (default `3017`).
- **Centralized PAC Distribution**: Clients fetch server PAC rules automatically and merge them with any local `pac.ini` rules (local rules always take priority over server rules). Restart this app after modifying PAC options for changes to take effect on subsequent client connections.

