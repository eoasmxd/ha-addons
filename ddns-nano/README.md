# DDNS Nano

[![Home Assistant Version](https://img.shields.io/badge/Home%20Assistant-2026.2.0%2B-blue.svg)](https://www.home-assistant.io/)

[English](https://github.com/eoasmxd/ha-addons/blob/main/ddns-nano/README.md) | [简体中文](https://github.com/eoasmxd/ha-addons/blob/main/ddns-nano/README.zh.md)

Zero-dependency, auditable DDNS client with independent IPv4/IPv6 control.

---

### About

**DDNS Nano** is a minimal DDNS client built purely with the Go standard library. Running on Home Assistant with host networking enabled, it independently probes your public IPv4/IPv6 addresses via user-specified HTTPS endpoints and keeps your DNS `A` and `AAAA` records in sync across 15 DNS providers.

### ✨ Key Features

- 🔒 **Zero-Dependency Core**: Built strictly on Go's standard library with no third-party dependencies for easy security auditing.
- 🌐 **Independent IPv4/IPv6 Control**: Configure IPv4 and IPv6 HTTPS probe URLs independently with host network access, without any hardcoded third-party probe services.

---

> 🔗 Upstream Repository: [DDNS Nano](https://github.com/eoasmxd/ddns-nano)

