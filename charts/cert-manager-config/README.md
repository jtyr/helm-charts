# cert-manager-config

![Version: 0.1.1](https://img.shields.io/badge/Version-0.1.1-informational?style=flat-square)

cert-manager ClusterIssuers (Let's Encrypt staging + prod via Cloudflare DNS-01) and the wildcard Certificate.

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| certificate.dnsNames | list | `["*.example.com"]` | Names covered by the certificate. Override per cluster. |
| certificate.issuer | string | `"letsencrypt-staging"` | ClusterIssuer to use (`letsencrypt-staging` or `letsencrypt-prod`). |
| certificate.namespace | string | `"traefik"` | Namespace for the certificate Secret (same namespace as the Gateway). |
| certificate.secretName | string | `"wildcard-tls"` | Secret (in the namespace below) that will hold the issued certificate. |
| cloudflareTokenSecret.key | string | `"api-token"` | Key within the Secret holding the token. |
| cloudflareTokenSecret.name | string | `"cloudflare-api-token"` | Secret name holding the Cloudflare API token. |
| dnsZones | list | `["example.com"]` | DNS zones the Cloudflare DNS-01 solver is selected for. Override per cluster. |
| email | string | `"admin@example.com"` | ACME account email (Let's Encrypt expiry notices). Override per cluster. |

## Author

Jiri Tyr
