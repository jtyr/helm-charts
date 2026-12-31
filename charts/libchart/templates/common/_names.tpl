{{- /*
Creates a default fully qualified app name. The name is truncated at 63 chars
because some Kubernetes name fields are limited to this (by the DNS naming
spec). If release name contains the chart name, it will be used as the full
name.
*/}}
{{- define "libchart.v1.fullname" }}
  {{- if .Values.fullnameOverride }}
    {{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
  {{- else }}
    {{- $name := default .Chart.Name .Values.nameOverride }}
    {{- if contains $name .Release.Name }}
      {{- .Release.Name | trunc 63 | trimSuffix "-" }}
    {{- else }}
      {{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
    {{- end }}
  {{- end }}
{{- end }}

{{- /* Expand the name of the chart */}}
{{- define "libchart.v1.name" }}
  {{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- /* Create chart name and version as used by the chart label */}}
{{- define "libchart.v1.chart" }}
  {{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- /*
Create the name of the service account to use. The name defined by the chart
(`serviceAccount.name`) is preferred over the name defined for the library
(`libchart.serviceAccount.name`). If there is none, use the full name or, if the
chart does not create the service account, the default service account.
*/}}
{{- define "libchart.v1.serviceAccountName" }}
  {{- $chart := .Values.serviceAccount | default dict }}
  {{- $name := coalesce $chart.name .Values.libchart.serviceAccount.name }}
  {{- if $name }}
    {{- $name }}
  {{- else if and (hasKey $chart "create") (not $chart.create) }}
    {{- "default" }}
  {{- else }}
    {{- template "libchart.v1.fullname" . }}
  {{- end }}
{{- end }}
