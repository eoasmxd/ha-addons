# S5Tunnel Server

[![Home Assistant Version](https://img.shields.io/badge/Home%20Assistant-2026.2.0%2B-blue.svg)](https://www.home-assistant.io/)

[English](README.md) | [简体中文](README.zh.md)

安全访问私有内网的加密代理隧道服务端。

---

### 关于

**S5Tunnel Server (`s5ts`)** 是一款基于纯 Go 标准库实现的轻量级 TLS 加密与 Token 认证代理隧道服务端，仅需对外保留单一安全入口，即可远程访问家中的 Home Assistant、NAS、路由器后台及局域网其他服务，无需将内网服务端口直接暴露至公网。

### ✨ 核心特性

- 🛡️ **单一加密入口**：全链路采用标准 TLS 加密与动态 Token 认证，零内网业务端口暴露。
- ⚡ **轻量高效**：纯 Go 标准库实现，低延迟且资源占用极低。
- 🌐 **单端口 SNI 复用**：支持按 TLS SNI 复用监听端口，可将其他域名或未匹配流量静态转发至本机或内网服务。
- 🧭 **集中式 PAC 分流**：支持在界面中直接配置服务端 PAC 分流规则，客户端连接时自动拉取并融合生效。

---

> 🔗 上游项目仓库：[S5Tunnel](https://github.com/eoasmxd/s5tunnel)

