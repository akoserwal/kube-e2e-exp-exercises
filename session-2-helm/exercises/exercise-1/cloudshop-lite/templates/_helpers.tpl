{{- define "cloudshop-lite.name" -}}
cloudshop-lite
{{- end -}}

{{- define "cloudshop-lite.labels" -}}
app.kubernetes.io/name: {{ include "cloudshop-lite.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: Helm
{{- end -}}


