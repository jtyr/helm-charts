# pronestheus

![Version: 0.2.0](https://img.shields.io/badge/Version-0.2.0-informational?style=flat-square) ![AppVersion: 1.1.1](https://img.shields.io/badge/AppVersion-1.1.1-informational?style=flat-square)

A Helm chart for the ProNestheus Nest thermostat Prometheus exporter.

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| affinity | object | `{}` | Affinity of the Pod. |
| env | list | `[]` | Environment variables of the container. |
| envFrom | list | `[]` | Sources of environment variables of the container. The application reads its credentials from `PRONESTHEUS_NEST_CLIENT_ID`, `PRONESTHEUS_NEST_CLIENT_SECRET`, `PRONESTHEUS_NEST_PROJECT_ID` and `PRONESTHEUS_NEST_REFRESH_TOKEN`. |
| fullnameOverride | string | `""` | Override the full name of the resources. |
| image.image | string | `"jtyr/docker/docker-factory/pronestheus"` | Name of the image. |
| image.pullPolicy | string | `"IfNotPresent"` | Pull policy of the image. |
| image.registry | string | `"ghcr.io"` | Registry of the image. |
| image.tag | string | `""` | Tag of the image. The `appVersion` of the chart is used by default. |
| imagePullSecrets | list | `[]` | Secrets for pulling the image from a private registry. |
| livenessProbe | object | See [`values.yaml`](values.yaml) file for more details. | Liveness probe of the container. Don't use `/metrics` because every request for it calls the Nest API, which has a low limit of requests. |
| nameOverride | string | `""` | Override the name of the chart. |
| nodeSelector | object | `{}` | Node selector of the Pod. |
| pdb.create | bool | `false` | Whether to create the PodDisruptionBudget. |
| pdb.maxUnavailable | string | `nil` | Maximum number or percentage of unavailable Pods. Set `minAvailable` to `null` to use it. |
| pdb.minAvailable | int | `1` | Minimum number or percentage of available Pods. |
| podAnnotations | object | `{}` | Annotations of the Pod. |
| podLabels | object | `{}` | Labels of the Pod. |
| podSecurityContext | object | See [`values.yaml`](values.yaml) file for more details. | Security context of the Pod. |
| readinessProbe | object | See [`values.yaml`](values.yaml) file for more details. | Readiness probe of the container. Don't use `/metrics` because every request for it calls the Nest API, which has a low limit of requests. |
| replicaCount | int | `1` | Number of replicas. |
| resources | object | See [`values.yaml`](values.yaml) file for more details. | Resources of the container. |
| securityContext | object | See [`values.yaml`](values.yaml) file for more details. | Security context of the container. |
| service.port | int | `9777` | Port of the application. |
| service.type | string | `"ClusterIP"` | Type of the Service. |
| serviceAccount.annotations | object | `{}` | Annotations of the ServiceAccount. |
| serviceAccount.automount | bool | `true` | Whether to mount the API credentials of the ServiceAccount. |
| serviceAccount.create | bool | `true` | Whether to create the ServiceAccount. |
| serviceAccount.name | string | `""` | Name of the ServiceAccount. The full name of the resources is used by default. |
| serviceMonitor.annotations | object | `{}` | Annotations of the ServiceMonitor. |
| serviceMonitor.enabled | bool | `true` | Whether to create the ServiceMonitor. |
| serviceMonitor.extraLabels | object | `{}` | Additional labels of the ServiceMonitor. |
| serviceMonitor.metricRelabelings | list | `[]` | Relabelings of the last endpoint applied to the scraped metrics. |
| serviceMonitor.metricsEndpoints | list | See [`values.yaml`](values.yaml) file for more details. | Endpoints with the metrics. |
| serviceMonitor.relabelings | list | `[]` | Relabelings of the last endpoint applied before the scrape. |
| tests.image | string | See [`values.yaml`](values.yaml) file for more details. | Image of the smoke test. It must contain `curl`. |
| tolerations | list | `[]` | Tolerations of the Pod. |
| volumeMounts | list | `[]` | Additional volume mounts of the container. |
| volumes | list | `[]` | Additional volumes of the Pod. |

## Author

Jiri Tyr
