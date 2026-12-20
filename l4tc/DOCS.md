# L4Tunnel Client Documentation

> 📖 **中文文档**: [DOCS.zh.md on GitHub](https://github.com/eoasmxd/ha-addons/blob/main/l4tc/DOCS.zh.md)

A Layer 4 TCP reverse proxy tunnel client.

> **Prerequisites**: This app requires a running **L4Tunnel Server (`l4ts`)**. For server deployment instructions, see [l4tunnel on GitHub](https://github.com/eoasmxd/l4tunnel).

### Quick Start

1. Go to the **Configuration** tab of the **L4Tunnel Client** app.
2. Fill in the connection settings:
   - **`server_addr`**: The public IP address or domain name of your L4Tunnel Server.
   - **`server_port`**: The service port of your L4Tunnel Server (default: `3007`).
   - **`server_sni`**: TLS SNI hostname sent to the server (optional; defaults to `server_addr` when empty).
   - **`token`**: The authentication password matching the server's token.
   - **`tls_verify`**: Whether to verify the server TLS certificate using system default trusted CAs (default: `false`; keep disabled if the server uses a self-signed certificate).
3. Configure your tunnels under **`tunnels`**:
   - `name`: Section name for the tunnel (e.g. `ha`, `ssh`).
   - `enabled`: Whether to enable this tunnel (default: `true`).
   - `local_ip`: Target local IP (default: `127.0.0.1`).
   - `local_port`: Local service port to expose (e.g. `8123` for Home Assistant).
   - `remote_port`: Remote port allocated on the L4Tunnel Server.
   - `remote_sni`: Comma-separated hostnames for SNI multiplexing on `remote_port`, supporting `*.example.com` (optional; leave empty for non-SNI fallback).
   - `health_check`: Whether to enable TCP health checks.
4. Click **Save** and start the app.
