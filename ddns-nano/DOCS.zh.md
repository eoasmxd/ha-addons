# DDNS Nano 使用文档

[English](DOCS.md) | [简体中文](DOCS.zh.md)

零依赖、易审计的 Home Assistant 双栈 DDNS 客户端。

> **上游项目**：关于安全约束、自建 Cloudflare Worker 探测源及独立二进制使用方式，请参见 [GitHub 仓库](https://github.com/eoasmxd/ddns-nano)。

### 快速开始

1. 进入 **DDNS Nano** 应用的 **“配置（Configuration）”** 页面。
2. 填写 DNS 服务商、凭证与目标域名信息：
   - **`dns_provider`**：选择 DNS 解析服务商（支持 `cloudflare`、`aliyun`、`dnspod`、`aws`、`gd`、`dgon`、`gcloud`、`namecheap`、`azure`、`ovh`、`hetznercloud`、`duckdns`、`porkbun`、`namesilo`、`vultr`）。
   - **`dns_id`**：服务商所需的 API ID / Key ID（无需填写的厂商留空即可，详见下表）。
   - **`dns_secret`**：对应服务商的密钥 / Token（详见下表）。
   - **`dns_zone`**：目标解析区域（`duckdns` 可留空自动提取，详见下表）。
   - **`domains`**：逗号分隔的待更新域名列表（例如 `example.com,home.example.com`）。
3. 至少填写一个公网 IP 探测地址：
   - **`ipv4_url`**：返回纯文本公网 IPv4 地址的 HTTPS 地址（填入即启用 `A` 记录更新，留空则不更新）。
   - **`ipv6_url`**：返回纯文本公网 IPv6 地址的 HTTPS 地址（填入即启用 `AAAA` 记录更新，留空则不更新）。
   - **`check_interval`**：轮询检查周期，支持 Go Duration 格式（默认 `5m`，例如 `30s`、`5m`、`1h`；设为 `0` 时仅执行单次后退出）。
4. 点击 **“保存（Save）”** 并启动应用。本应用已默认开启宿主机网络（`host_network: true`），以便正确探测宿主机公网 IPv6 地址。

> **关于探测地址**：应用默认不内置也不预填任何第三方探测源。您可以填入任意返回纯文本公网 IP 的 `https://` 接口（例如 `https://ipv4.icanhazip.com/`、`https://ipv6.icanhazip.com/`），也可以部署[上游仓库](https://github.com/eoasmxd/ddns-nano)内置的零依赖双栈 Cloudflare Worker，并将同一 HTTPS 地址同时填入 `ipv4_url` 与 `ipv6_url`。

---

### 服务商参数对照表

| `dns_provider`（服务商） | `dns_id` | `dns_secret` | `dns_zone` |
| :--- | :--- | :--- | :--- |
| `cloudflare`（Cloudflare） | - | API Token | Zone ID |
| `aliyun`（阿里云） | AccessKeyId | AccessKeySecret | 主域名（`example.com`） |
| `dnspod`（腾讯云 DNSPod） | SecretId | SecretKey | 主域名（`example.com`） |
| `aws`（AWS Route 53） | Access Key ID | Secret Access Key | Hosted Zone ID（`Z123456`） |
| `gd`（GoDaddy） | API Key | API Secret | 主域名（`example.com`） |
| `dgon`（DigitalOcean） | - | API Token | 主域名（`example.com`） |
| `gcloud`（Google Cloud DNS） | Project ID | OAuth2 Bearer Token / Service Account JSON | Managed Zone Name |
| `namecheap`（Namecheap） | `ApiUser:ClientIp`（默认 `127.0.0.1`） | API Key | 主域名（`example.com`） |
| `azure`（Azure DNS） | `TenantID/ClientID` | Client Secret | `SubscriptionID/ResourceGroup/ZoneName` |
| `ovh`（OVHcloud） | Application Key（`AK`） | `ApplicationSecret:ConsumerKey`（`AS:CK`） | 主域名（`example.com` 或 `ovh-us/example.com`） |
| `hetznercloud`（Hetzner Cloud） | - | API Token | 主域名（`example.com`） |
| `duckdns`（DuckDNS） | - | Token | 可选（留空时自动从 `domains` 提取） |
| `porkbun`（Porkbun） | API Key | Secret API Key | 主域名（`example.com`） |
| `namesilo`（NameSilo） | - | API Key | 主域名（`example.com`） |
| `vultr`（Vultr） | - | API Key | 主域名（`example.com`） |

