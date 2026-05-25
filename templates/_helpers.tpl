{{/*
  Helper to construct the image string
  Usage: {{ include "app.image" (dict "root" $ "comp" $comp) }}
*/}}
{{- define "app.image" -}}
  {{- $reg := .comp.image.registry | default .root.Values.global.registry -}}
  {{- $repo := .comp.image.repository -}}
  
  {{- /* Determine the tag: Component Tag -> fallback to Chart.AppVersion -> fallback to "latest" */}}
  {{- $tag := .comp.image.tag | default .root.Chart.AppVersion | default "latest" -}}
  
  {{- if and $reg $repo $tag -}}
    {{- printf "%s/%s:%s" $reg $repo $tag -}}
  {{- else -}}
    {{- "invalid-image-config" -}}
  {{- end -}}
{{- end -}}
{{/* Generate standard labels */}}
{{- define "app.labels" -}}
app.kubernetes.io/name: {{ $.Values.appName }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- if .component }}
app.kubernetes.io/component: {{ .component }}
{{- end }}
{{- end -}}
