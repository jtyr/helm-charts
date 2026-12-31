{{- /* Common labels */}}
{{- define "libchart.v1.labels" -}}
helm.sh/chart: {{ template "libchart.v1.chart" . }}
{{ template "libchart.v1.selectorLabels" . }}
{{- with .Chart.AppVersion }}
  {{- "\n" }}app.kubernetes.io/version: {{ . | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{- /* Selector labels */}}
{{- define "libchart.v1.selectorLabels" -}}
app.kubernetes.io/name: {{ template "libchart.v1.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}
