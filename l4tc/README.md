# L4Tunnel Client

[![Home Assistant Version](https://img.shields.io/badge/Home%20Assistant-2026.2.0%2B-blue.svg)](https://www.home-assistant.io/)

[English](https://github.com/eoasmxd/ha-addons/blob/main/l4tc/README.md) | [简体中文](https://github.com/eoasmxd/ha-addons/blob/main/l4tc/README.zh.md)

Layer 4 TCP reverse proxy tunnel client.

---

### About

**L4Tunnel Client (`l4tc`)** is a lightweight Layer 4 reverse proxy tunnel client designed to expose your local Home Assistant instance or internal network services to public networks safely and efficiently.

### ✨ Key Features

- ⚡ **Pure Layer-4 TCP Forwarding**: Zero Layer-7 parsing overhead with low latency, minimal resource usage, and native compatibility with WebSocket and end-to-end TLS.
- 🌐 **Port SNI Multiplexing**: Multiplex a single server port by TLS SNI to share ports effortlessly with the control channel and other HTTPS/TLS services.
- 🔒 **Standard TLS & Authentication**: Mandatory TLS transport with `token` authentication and optional server certificate verification.

---

> 🔗 Upstream Repository: [L4Tunnel](https://github.com/eoasmxd/l4tunnel)
