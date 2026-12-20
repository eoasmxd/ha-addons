# L4Tunnel Client

[![Home Assistant Version](https://img.shields.io/badge/Home%20Assistant-2026.2.0%2B-blue.svg)](https://www.home-assistant.io/)

[English](README.md) | [简体中文](README.zh.md)

四层 TCP 反向代理内网穿透客户端。

---

### 关于

**L4Tunnel Client (`l4tc`)** 是一款轻量的四层反向代理穿透客户端，旨在安全、高效地将本地 Home Assistant 实例或内网服务穿透映射至公网。

### ✨ 核心特性

- ⚡ **纯四层 TCP 转发**：零七层解析开销，低延迟、低资源占用，原生兼容 WebSocket 与端到端 TLS。
- 🌐 **端口 SNI 复用**：支持按 TLS SNI 复用服务端同一端口，轻松与控制通道及其他 HTTPS/TLS 服务共享端口。
- 🔒 **标准 TLS 加密与认证**：全链路强制 TLS 传输，支持 `token` 接入鉴权与可选服务端证书校验。

---

> 🔗 上游项目仓库：[L4Tunnel](https://github.com/eoasmxd/l4tunnel)

