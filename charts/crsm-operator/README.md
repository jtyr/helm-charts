# crsm-operator

![Version: 0.1.1](https://img.shields.io/badge/Version-0.1.1-informational?style=flat-square) ![AppVersion: 0.2.0](https://img.shields.io/badge/AppVersion-0.2.0-informational?style=flat-square)

A Helm chart for the CRSM Operator.

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| affinity | object | `{}` | Affinity of the Pod. |
| crsmSelector | string | `""` | Label selector of the CustomResourceStateMetrics resources processed by the operator. All are processed by default. |
| env | list | `[]` | Environment variables of the container. |
| envFrom | list | `[]` | Sources of environment variables of the container. |
| fullnameOverride | string | `""` | Override the full name of the resources. |
| image.image | string | `"jtyr/docker/crsm-operator"` | Name of the image. |
| image.pullPolicy | string | `"IfNotPresent"` | Pull policy of the image. |
| image.registry | string | `"ghcr.io"` | Registry of the image. |
| image.tag | string | `""` | Tag of the image. The `appVersion` of the chart is used by default. |
| imagePullSecrets | list | `[]` | Secrets for pulling the image from a private registry. |
| livenessProbe | object | See [`values.yaml`](values.yaml) file for more details. | Liveness probe of the container. |
| nameOverride | string | `""` | Override the name of the chart. |
| namespaceSelector | string | `""` | Label selector of the Namespaces whose CustomResourceStateMetrics resources are processed by the operator. All are processed by default. |
| networkPolicy.egress | list | `[]` | Rules for the outgoing traffic. Everything is allowed if empty. The operator needs the API of Kubernetes and DNS. |
| networkPolicy.enabled | bool | `false` | Whether to create the NetworkPolicy. |
| networkPolicy.metricsFrom | list | `[]` | Sources that can read the metrics. All are allowed if empty. The smoke test is always allowed. |
| nodeSelector | object | `{}` | Node selector of the Pod. |
| pdb.create | bool | `false` | Whether to create the PodDisruptionBudget. |
| pdb.maxUnavailable | string | `nil` | Maximum number or percentage of unavailable Pods. Set `minAvailable` to `null` to use it. |
| pdb.minAvailable | int | `1` | Minimum number or percentage of available Pods. |
| podAnnotations | object | `{}` | Annotations of the Pod. |
| podLabels | object | `{}` | Labels of the Pod. |
| podSecurityContext | object | See [`values.yaml`](values.yaml) file for more details. | Security context of the Pod. |
| rbac.create | bool | `true` | Whether to create the ClusterRoles and the ClusterRoleBinding. |
| readinessProbe | object | See [`values.yaml`](values.yaml) file for more details. | Readiness probe of the container. |
| replicaCount | int | `1` | Number of replicas. Only one of them is active, the others are waiting to take over. |
| resources | object | See [`values.yaml`](values.yaml) file for more details. | Resources of the container. |
| securityContext | object | See [`values.yaml`](values.yaml) file for more details. | Security context of the container. |
| service.port | int | `8443` | Port of the Service. |
| service.type | string | `"ClusterIP"` | Type of the Service. |
| serviceAccount.annotations | object | `{}` | Annotations of the ServiceAccount. |
| serviceAccount.automount | bool | `true` | Whether to mount the API credentials of the ServiceAccount. |
| serviceAccount.create | bool | `true` | Whether to create the ServiceAccount. |
| serviceAccount.name | string | `""` | Name of the ServiceAccount. The full name of the resources is used by default. |
| serviceMonitor.annotations | object | `{}` | Annotations of the ServiceMonitor. |
| serviceMonitor.enabled | bool | `true` | Whether to create the ServiceMonitor. |
| serviceMonitor.extraLabels | object | `{}` | Additional labels of the ServiceMonitor. |
| serviceMonitor.interval | string | `"60s"` | Interval of the scrapes. |
| serviceMonitor.metricRelabelings | list | `[]` | Relabelings applied to the scraped metrics. |
| serviceMonitor.relabelings | list | `[]` | Relabelings applied before the scrape. |
| tests.image | string | See [`values.yaml`](values.yaml) file for more details. | Image of the smoke test. It must contain `curl`. |
| tolerations | list | `[]` | Tolerations of the Pod. |
| volumeMounts | list | `[]` | Additional volume mounts of the container. |
| volumes | list | `[]` | Additional volumes of the Pod. |

## Author

Jiri Tyr
