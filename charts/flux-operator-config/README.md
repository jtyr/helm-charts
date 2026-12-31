# flux-operator-config

![Version: 0.1.3](https://img.shields.io/badge/Version-0.1.3-informational?style=flat-square)

Configuration for the Flux Operator - the FluxInstance that syncs the GitOps repository and the binding to the built-in flux-web-admin role for UI access.

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| components | list | See [`values.yaml`](values.yaml) file for more details. | Flux controllers to install. |
| distribution.registry | string | `"ghcr.io/fluxcd"` | OCI registry for the Flux controller images. |
| distribution.version | string | `"2.x"` | Flux version to install ("2.x" tracks the latest 2.x, or pin like "2.7.0"). |
| sync.decryptionSecret | string | `"sops-age"` | age Secret (in the release namespace) for SOPS decryption of synced manifests; empty disables decryption. |
| sync.path | string | `"gitops"` | Path within the repository to reconcile. |
| sync.provider | string | `"github"` | Source authentication provider (`github` enables GitHub App auth). |
| sync.pullSecret | string | `"flux-system"` | Secret (GitHub App auth) in the release namespace used to authenticate. |
| sync.ref | string | `"refs/heads/main"` | Git reference to sync (branch, tag or commit). |
| sync.url | string | `"https://github.com/jtyr/turingpi-gitops.git"` | Git repository URL (HTTPS) to sync from. |

## Author

Jiri Tyr
