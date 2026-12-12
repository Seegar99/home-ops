apiVersion: v1alpha1
kind: HostnameConfig
auto:
  $patch: delete
hostname: {{ .Node.Host }}
