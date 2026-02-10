
{{- define "sdk.imageUrl" -}}
{{- $appName := .appName -}}
{{- $repositoryName := .imageRoot.repository -}}
{{- $separator := ":" -}}
{{- $termination := .imageRoot.tag | toString -}}
{{- if .global }}
    {{- if .global.image }}
      {{- if hasKey .global.image $appName }}
        {{- $termination = index .global.image $appName -}}
      {{- end -}}
    {{- end -}}
{{- end -}}
{{/*如果tag不存在，则默认为latest*/}}
{{- if not $termination }}
    {{- $termination = "latest" -}}
{{- end -}}
{{- if eq "bj" .region }}
  {{- printf "platform-bj-registry.cn-beijing.cr.aliyuncs.com/platform/%s%s%s"  $appName $separator $termination -}}
{{- else }}
  {{- printf "platform-hk-registry.cn-hongkong.cr.aliyuncs.com/platform/%s%s%s"  $appName $separator $termination -}}
{{- end -}}
{{- end -}}

{{- define "common.imageUrl" -}}
{{- $appName := .appName -}}
{{- $repositoryName := .imageRoot.repository -}}
{{- $separator := ":" -}}
{{- $termination := .imageRoot.tag | toString -}}
{{- if .global }}
    {{- if .global.image }}
      {{- if hasKey .global.image $appName }}
        {{- $imageConfig := index .global.image $appName -}}
        {{- if not $imageConfig.repository }}
            {{- $repositoryName := .imageRoot.repository -}}
        {{- else -}}
            {{- $repositoryName = $imageConfig.repository -}}
        {{- end -}}
        {{- $termination = $imageConfig.tag -}}
      {{- end -}}
    {{- end -}}
{{- else -}}
{{/*如果tag不存在，则默认为latest*/}}
{{- if not $termination }}
    {{- $termination = "latest" -}}
{{- end -}}
{{- end -}}
{{- printf "%s%s%s"  $repositoryName $separator $termination -}}
{{- end -}}


{{- define "sdk.image" -}}
{{ include "sdk.imageUrl" (dict "imageRoot" .Values.image "global" .Values.global "appName" .Values.appname "region" .Values.region) }}
{{- end -}}

{{- define "common.image" -}}
{{ include "common.imageUrl" (dict "imageRoot" .Values.image "global" .Values.global "appName" .Chart.Name) }}
{{- end -}}

{{/*获取部署数量*/}}
{{- define "common.replicaCount" -}}
{{- $appName := .appName -}}
{{- $num := .replicaCount -}}
{{- if .global }}
    {{- if .global.replicaCount }}
      {{- if hasKey .global.replicaCount $appName }}
        {{- $num = index .global.replicaCount $appName -}}
      {{- end -}}
    {{- end -}}
{{- end -}}
{{- $num | int -}}
{{- end -}}

{{- define "common.replicas" -}}
{{ include "common.replicaCount" (dict "replicaCount" .Values.replicaCount "global" .Values.global "appName" .Chart.Name ) }}
{{- end -}}