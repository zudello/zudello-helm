{{- define "zudello.getTimeZone" -}}
{{/* 
Returns the configured timezone for the cluster.

For example:
- {{ template "zudello.getTimeZone" }}

*/}}
{{- $response := (lookup "v1" "ConfigMap" "default" "cluster-details") -}}
{{- if not (empty $response) -}}
    {{- $timeZone := $response.data.CLUSTER_TIMEZONE -}}
    {{- if empty $timeZone -}}
        {{- required "timeZone not set in cluster, rerun devops helm upgrade" $timeZone -}}
    {{- end -}}
    {{- $timeZone -}}
{{- else -}}
    {{- "getTimeZone dry-run not valid in production" -}}
{{- end -}}{{/* zudello.getTimezone */}}
{{- end -}}


{{- define "zudello.getClusterPhase" -}}
{{/*
Returns the current phase of the cluster, one of:
- dev
- stage
- prod

For example:
- {{ template "zudello.getClusterPhase" . }}

It does this by extracting the phase from .Values.clusterName
*/}}
{{- $clusterName := .Values.clusterName -}}
{{- if hasSuffix "-global" $clusterName -}}
    {{- $clusterName = trimSuffix "-global" $clusterName -}}
{{- else if hasSuffix "-trust" $clusterName -}}
    {{- $clusterName = trimSuffix "-trust" $clusterName -}}
{{- end -}}
{{- if hasSuffix "-dev" $clusterName -}}
    dev
{{- else if hasSuffix "-stage" $clusterName -}}
    stage
{{- else if hasSuffix "-prod" $clusterName -}}
    prod
{{- else -}}
    {{- required "Could not determine cluster phase from cluster name, ensure it contains one of -dev, -stage or -prod" .Values.clusterName -}}
{{- end -}}
{{- end -}}


{{- define "zudello.getPinnedAZ" -}}
{{/* 
Returns the configured pinnedAZ for the cluster.

For example:
- {{ template "zudello.getPinnedAZ" }}

*/}}
{{- $response := (lookup "v1" "ConfigMap" "default" "cluster-data-annotations") -}}
{{- if not (empty $response) -}}
    {{- $pinnedAz := $response.data.awsPinnedAZ -}}
    {{- if empty $pinnedAz -}}
        {{- required "pinnedAz not set in cluster, rerun devops helm upgrade" $pinnedAz -}}
    {{- end -}}
    {{- $pinnedAz -}}
{{- else -}}
    {{- "getPinnedAZ dry-run not valid in production" -}}
{{- end -}}{{/* zudello.getPinnedAZ */}}
{{- end -}}


{{- define "zudello.getAwsLbcVpcId" -}}
{{/* 
Returns the configured (in devops repo) awsLbcVpcId for the cluster.

For example:
vpcId: {{ template "zudello.getAwsLbcVpcId" }}

*/}}
{{- $response := (lookup "v1" "ConfigMap" "default" "cluster-data-annotations") -}}
{{- if not (empty $response) -}}
    {{-  $lbcVpcId := $response.data.awsLbcVpcId -}}
    {{- if empty $lbcVpcId -}}
    {{- required "awsLbcVpcId not set in cluster, rerun devops helm upgrade" $lbcVpcId -}}
    {{- end -}}
    {{- $lbcVpcId -}}
    {{- end -}}{{/* zudello.getAwsLbcVpcId */}}
{{- end -}}

{{- define "zudello.createNamespace" -}}
{{/*
Create the desired namespace, if it does not exist already.

For example
{{- template "zudello.createNamespace" "new-namespace" -}}

*/}}
{{- $response := (lookup "v1" "Namespace" "" . ) -}}
{{- if empty $response }}
---

apiVersion: v1
kind: Namespace
metadata:
  name: {{ . | quote }}
  annotations:
    "helm.sh/resource-policy": keep
    "helm.sh/hook": pre-install,pre-upgrade
    "helm.sh/hook-weight": "-20"
{{- end -}}
{{- end -}}


{{- define "zudello.getFrontEndBaseUrl" -}}
{{/* 
Returns the front end base url for the cluster (no trailing slash)

For example:
- {{ template "zudello.getFrontEndBaseUrl" }}

*/}}
{{- $response := (lookup "v1" "ConfigMap" "default" "cluster-details") -}}
{{- if not (empty $response) -}}
    {{- $frontEndUrl := $response.data.FRONT_END_BASE_URL -}}
    {{- if empty $frontEndUrl -}}
        {{- required "frontEndUrl not set in cluster, rerun devops helm upgrade" $frontEndUrl -}}
    {{- end -}}
    {{- $frontEndUrl -}}
{{- else -}}
    {{- "frontEndUrl dry-run not valid in production" -}}
{{- end -}}{{/* zudello.getFrontEndBaseUrl */}}
{{- end -}}
