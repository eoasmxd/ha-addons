# S5Tunnel Server 使用文档

[English](DOCS.md) | [简体中文](DOCS.zh.md)

安全访问私有内网的加密代理隧道服务端，无需将 Home Assistant 或局域网服务端口逐一暴露至公网。

> **前置要求**：需配合 **S5Tunnel Client**（桌面端或 Android 客户端）连接使用。关于客户端配置、PAC 分流规则及单端口 SNI 复用等进阶用法，请参见 [S5Tunnel GitHub 仓库](https://github.com/eoasmxd/s5tunnel)。

### 快速开始

1. 进入 **S5Tunnel Server** 应用的 **“配置（Configuration）”** 页面。
2. 按需填写服务参数：
   - **`bind_addr`**：服务端监听的网卡 IP 地址（默认 `0.0.0.0`）。
   - **`bind_port`**：服务端监听端口（默认 `3017`）。
   - **`bind_sni`**：服务端隧道自身响应的 SNI 域名列表（可选，逗号分隔，支持 `*.example.com`；留空表示兜底路由）。
   - **`token`**：客户端接入认证令牌（对外暴露前请务必将默认值 `12345678` 修改为强密码）。
   - **`tls_cert_file`**：可选自定义 TLS 证书路径。与私钥路径同时留空时，系统将在内存中自动生成自签名证书；填写相对路径时默认从 `/ssl/` 目录读取。
   - **`tls_key_file`**：可选自定义 TLS 私钥路径。需与 `tls_cert_file` 同时填写或同时留空；填写相对路径时默认从 `/ssl/` 目录读取。
   - **`pac_proxy`**：可选走隧道目标列表。每项填写一条，自动识别单个 IPv4、IPv4 CIDR 网段或域名（不支持 IPv6）。示例：`192.168.1.0/24`、`home.arpa`、`lan`。
   - **`pac_direct`**：可选强制直连目标列表，优先级高于 `pac_proxy`。每项填写一条，支持单个 IPv4、IPv4 CIDR 网段或域名。注意：当 `pac_proxy` 与 `pac_direct` 均为空时，服务端不会生成和下发 PAC 规则。
   - **`forwards`**：可选同端口静态转发规则列表，复用 `[common]` 监听端口按 SNI 转发外部流量。
     - `name`：规则名称（需唯一）。
     - `enabled`：是否启用该条规则（默认 `true`）。
     - `bind_sni`：匹配的 SNI 域名列表（可选，逗号分隔，支持 `*.example.com`；留空表示兜底路由）。
     - `target_addr`：转发目标 IP 或域名（必填）。
     - `target_port`：转发目标服务端口（必填）。
3. 点击 **“保存（Save）”** 并启动应用。

---

### Home Assistant 场景联动提示

- **配合 ACME Nano 使用自定义证书**：本应用以只读方式挂载了 `/ssl` 目录（`ssl:ro`）。若您使用同仓库的 **ACME Nano**（或其他写入 `/ssl/` 的证书工具）签发证书，只需在 `tls_cert_file` 和 `tls_key_file` 中直接填写相对文件名（如 `fullchain.pem` 与 `privkey.pem`）即可。
- **无公网 IP 时配合同机 L4Tunnel Client 联动**：由于 **S5Tunnel Server** 运行在宿主机网络（`host_network: true`），而 **L4Tunnel Client** 运行在默认桥接网络，请保持 `bind_addr` 为 `0.0.0.0`，并在 **L4Tunnel Client** 的 `tunnels` 规则中将 `local_ip` 填写为 Home Assistant 宿主机的局域网 IP、`local_port` 填写为 `bind_port`（默认 `3017`），切勿填写 `127.0.0.1`。
- **集中式 PAC 分发与合并**：客户端会自动从服务端拉取 PAC 规则，并与本地 `pac.ini` 规则融合生效（本地规则优先级高于服务端规则）。修改本应用中的 PAC 配置后，重启应用即可使后续客户端连接生效。

