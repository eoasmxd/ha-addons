# DDNS Nano Documentation

> 📖 **中文文档**: [DOCS.zh.md on GitHub](https://github.com/eoasmxd/ha-addons/blob/main/ddns-nano/DOCS.zh.md)

A zero-dependency, auditable DDNS client with independent IPv4/IPv6 control for Home Assistant.

> **Upstream Project**: For security constraints, self-hosted Worker deployment, and standalone binaries, see [DDNS Nano on GitHub](https://github.com/eoasmxd/ddns-nano).

### Quick Start

1. Go to the **Configuration** tab of the **DDNS Nano** app.
2. Configure the DNS provider, credentials, and target records:
   - **`dns_provider`**: Select your DNS provider (`cloudflare`, `aliyun`, `dnspod`, `aws`, `gd`, `dgon`, `gcloud`, `namecheap`, `azure`, `ovh`, `hetznercloud`, `duckdns`, `porkbun`, `namesilo`, or `vultr`).
   - **`dns_id`**: API ID / Key ID required by your provider (leave empty if not required; see the reference table below).
   - **`dns_secret`**: API Secret / Token for your provider (see the reference table below).
   - **`dns_zone`**: Target DNS zone, Zone ID, or root domain for your provider (optional for `duckdns`; see the reference table below).
   - **`domains`**: Comma-separated list of domains to update (e.g. `example.com,home.example.com`).
3. Configure at least one public IP probe URL:
   - **`ipv4_url`**: HTTPS URL returning your plain-text public IPv4 address (enables `A` record updates; leave empty to disable).
   - **`ipv6_url`**: HTTPS URL returning your plain-text public IPv6 address (enables `AAAA` record updates; leave empty to disable).
   - **`check_interval`**: Polling interval in Go duration format (default: `5m`, e.g. `30s`, `5m`, `1h`; set `0` to run once and exit).
4. Click **Save** and start the app. Host networking is enabled automatically so the app can detect your host's public IPv6 address.

> **Probe URLs**: No third-party probe URLs are hardcoded or pre-filled. You can specify any plain-text HTTPS endpoint (for example, `https://ipv4.icanhazip.com/` / `https://ipv6.icanhazip.com/`), or deploy the zero-dependency dual-stack Cloudflare Worker included in the [upstream repository](https://github.com/eoasmxd/ddns-nano) and pass the same HTTPS URL to both `ipv4_url` and `ipv6_url`.

---

### DNS Provider Reference

| `dns_provider` (Provider) | `dns_id` | `dns_secret` | `dns_zone` |
| :--- | :--- | :--- | :--- |
| `cloudflare` (Cloudflare) | - | API Token | Zone ID |
| `aliyun` (Alibaba Cloud) | AccessKeyId | AccessKeySecret | Root domain (`example.com`) |
| `dnspod` (Tencent Cloud DNSPod) | SecretId | SecretKey | Root domain (`example.com`) |
| `aws` (AWS Route 53) | Access Key ID | Secret Access Key | Hosted Zone ID (`Z123456`) |
| `gd` (GoDaddy) | API Key | API Secret | Root domain (`example.com`) |
| `dgon` (DigitalOcean) | - | API Token | Root domain (`example.com`) |
| `gcloud` (Google Cloud DNS) | Project ID | OAuth2 Bearer Token / Service Account JSON | Managed Zone Name |
| `namecheap` (Namecheap) | `ApiUser:ClientIp` (default `127.0.0.1`) | API Key | Root domain (`example.com`) |
| `azure` (Azure DNS) | `TenantID/ClientID` | Client Secret | `SubscriptionID/ResourceGroup/ZoneName` |
| `ovh` (OVHcloud) | Application Key (`AK`) | `ApplicationSecret:ConsumerKey` (`AS:CK`) | Domain (`example.com` or `ovh-us/example.com`) |
| `hetznercloud` (Hetzner Cloud) | - | API Token | Root domain (`example.com`) |
| `duckdns` (DuckDNS) | - | Token | Optional (leave empty to auto-extract from `domains`) |
| `porkbun` (Porkbun) | API Key | Secret API Key | Root domain (`example.com`) |
| `namesilo` (NameSilo) | - | API Key | Root domain (`example.com`) |
| `vultr` (Vultr) | - | API Key | Root domain (`example.com`) |

