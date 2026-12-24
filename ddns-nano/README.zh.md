# DDNS Nano

[![Home Assistant Version](https://img.shields.io/badge/Home%20Assistant-2026.2.0%2B-blue.svg)](https://www.home-assistant.io/)

[English](README.md) | [简体中文](README.zh.md)

零依赖、易审计的双栈 DDNS 客户端。

---

### 关于

**DDNS Nano** 是一款基于纯 Go 标准库零依赖实现的极简 DDNS 客户端，在 Home Assistant 宿主机网络模式下独立探测公网 IPv4/IPv6 地址，支持 15 家主流 DNS 服务商的 `A` / `AAAA` 记录自动同步。

### ✨ 核心特性

- 🔒 **零外部依赖内核**：完全基于纯 Go 标准库编写，无任何第三方依赖，代码结构精简、易于审计。
- 🌐 **独立 IPv4/IPv6 双栈控制**：通过宿主机网络按协议栈独立指定 HTTPS 探测地址，程序不内置任何第三方探测源。

---

> 🔗 上游项目仓库：[DDNS Nano](https://github.com/eoasmxd/ddns-nano)

