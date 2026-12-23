<div align="center">

# 🏠 home-ops

### ☸ Kubernetes cluster powering my homelab

_... managed with Flux, running on Talos Linux, deployed on a single Beelink mini-PC_ ⚡

[![Talos](https://img.shields.io/endpoint?url=https%3A%2F%2Fkromgo.colinpobrien.com%2Fbadges%2Ftalos_version%3Fformat%3Dshields&style=for-the-badge&logo=talos)](https://www.talos.dev/)
[![Kubernetes](https://img.shields.io/endpoint?url=https%3A%2F%2Fkromgo.colinpobrien.com%2Fbadges%2Fkubernetes_version%3Fformat%3Dshields&style=for-the-badge&logo=kubernetes&logoColor=white)](https://kubernetes.io/)
[![Flux](https://img.shields.io/endpoint?url=https%3A%2F%2Fkromgo.colinpobrien.com%2Fbadges%2Fflux_version%3Fformat%3Dshields&style=for-the-badge&logo=flux&logoColor=white)](https://fluxcd.io/)
[![Status Page](https://img.shields.io/badge/Status_Page-online-green?style=for-the-badge)](https://status.colinpobrien.com)

[![Age](https://img.shields.io/endpoint?url=https%3A%2F%2Fkromgo.colinpobrien.com%2Fbadges%2Fcluster_age_days%3Fformat%3Dshields&style=flat-square)](https://github.com/Seegar99/home-ops)
[![Uptime](https://img.shields.io/endpoint?url=https%3A%2F%2Fkromgo.colinpobrien.com%2Fbadges%2Fcluster_uptime_days%3Fformat%3Dshields&style=flat-square)](https://github.com/Seegar99/home-ops)
[![Nodes](https://img.shields.io/endpoint?url=https%3A%2F%2Fkromgo.colinpobrien.com%2Fbadges%2Fcluster_node_count%3Fformat%3Dshields&style=flat-square)](https://github.com/Seegar99/home-ops)
[![Pods](https://img.shields.io/endpoint?url=https%3A%2F%2Fkromgo.colinpobrien.com%2Fbadges%2Fcluster_pod_count%3Fformat%3Dshields&style=flat-square)](https://github.com/Seegar99/home-ops)
[![CPU](https://img.shields.io/endpoint?url=https%3A%2F%2Fkromgo.colinpobrien.com%2Fbadges%2Fcluster_cpu_usage%3Fformat%3Dshields&style=flat-square)](https://github.com/Seegar99/home-ops)
[![Memory](https://img.shields.io/endpoint?url=https%3A%2F%2Fkromgo.colinpobrien.com%2Fbadges%2Fcluster_memory_usage%3Fformat%3Dshields&style=flat-square)](https://github.com/Seegar99/home-ops)
[![Alerts](https://img.shields.io/endpoint?url=https%3A%2F%2Fkromgo.colinpobrien.com%2Fbadges%2Fcluster_alert_count%3Fformat%3Dshields&style=flat-square)](https://status.colinpobrien.com)

</div>

---

## 📖 Overview

This repository defines the entire state of my single-node Kubernetes cluster using a GitOps approach. Every application, secret, and piece of infrastructure is declared in code and automatically reconciled by [Flux](https://fluxcd.io/).

The cluster runs on a **Beelink EQi12** mini-PC (Intel i5-1235U, 24GB RAM, 2TB NVMe) with [Talos Linux](https://www.talos.dev/) as the OS. Based on the [onedr0p/cluster-template](https://github.com/onedr0p/cluster-template).

## 🏗️ Architecture

```
Internet ──► Cloudflare Tunnel ──► envoy-external (.232)
                                     ├── status.colinpobrien.com        ──► Gatus
                                     ├── kromgo.colinpobrien.com        ──► kromgo (README badges)
                                     ├── kritika.colinpobrien.com       ──► Kritika (GitHub webhook only)
                                     ├── flux-webhook.colinpobrien.com  ──► Flux GitHub receiver
                                     └── echo.colinpobrien.com          ──► Echo

LAN / WireGuard VPN ──► UniFi DNS ──► envoy-internal (.231)
                                     ├── jellyfin.colinpobrien.com      ──► Jellyfin
                                     ├── kritika.colinpobrien.com       ──► Kritika (dashboard)
                                     └── photos.colinpobrien.com        ──► Immich
```

All external traffic flows through a [Cloudflare Tunnel](https://developers.cloudflare.com/cloudflare-one/connections/connect-networks/) — no ports are opened on the home network. [Envoy Gateway](https://gateway.envoyproxy.io/) handles routing via the Kubernetes Gateway API. Public DNS records are created in Cloudflare by external-dns; local records for internal routes are created on the UniFi gateway by a second external-dns instance. Immich and Jellyfin are LAN/VPN-only, and Grafana is reached with `kubectl port-forward`.

## 🖥️ Hardware

| | |
|---|---|
| **Device** | Beelink EQi12 |
| **CPU** | Intel Core i5-1235U (10C/12T, up to 4.4GHz) |
| **RAM** | 24GB LPDDR5 |
| **Storage** | 2TB NVMe SSD (Crucial P310) |
| **Network** | Dual Gigabit LAN, WiFi 6 |
| **OS** | Talos Linux (see badge above) |
| **Role** | Single-node (control plane + worker) |

## ⚙️ Cluster Components

### 🧱 Core Infrastructure

| Component | Description |
|---|---|
| [Talos Linux](https://www.talos.dev/) | Immutable Kubernetes OS |
| [Flux](https://fluxcd.io/) | GitOps reconciliation |
| [Cilium](https://cilium.io/) | eBPF-based CNI and network policies |
| [CoreDNS](https://coredns.io/) | Cluster DNS |
| [SOPS](https://github.com/getsops/sops) | Secret encryption with [age](https://github.com/FiloSottile/age) |

### 🌐 Networking

| Component | Description |
|---|---|
| [Envoy Gateway](https://gateway.envoyproxy.io/) | Gateway API ingress controller |
| [Cloudflare Tunnel](https://github.com/cloudflare/cloudflared) | Zero-trust external access |
| [external-dns](https://github.com/kubernetes-sigs/external-dns) | Automated Cloudflare DNS records |
| [external-dns UniFi webhook](https://github.com/home-operations/external-dns-unifi-webhook) | Local DNS records on the UniFi gateway for internal routes |
| [k8s-gateway](https://github.com/ori-edge/k8s_gateway) | Internal split-horizon DNS |
| [cert-manager](https://cert-manager.io/) | TLS certificates via Let's Encrypt |

### 📊 Monitoring & Observability

| Component | Description |
|---|---|
| [Prometheus](https://prometheus.io/) + [Grafana](https://grafana.com/) | Metrics, dashboards, and alerting |
| [Loki](https://grafana.com/oss/loki/) | Log aggregation |
| [Alloy](https://grafana.com/oss/alloy/) | Telemetry collection |
| [Gatus](https://gatus.io/) | Endpoint health monitoring + Discord alerts ([status.colinpobrien.com](https://status.colinpobrien.com)); checks are generated from HTTPRoutes by [gatus-sidecar](https://github.com/home-operations/gatus-sidecar) |
| [kromgo](https://github.com/home-operations/kromgo) | Prometheus-backed status badges for this README |
| [Trivy Operator](https://aquasecurity.github.io/trivy-operator/) | Container image vulnerability scanning |

### 📺 Applications

| App | Description |
|---|---|
| [Immich](https://immich.app/) | Photo and video backup, LAN/VPN only 📷 |
| [Kritika](https://github.com/home-operations/kritika) | AI pull request reviewer, dashboard LAN/VPN only 🐦 |
| [Jellyfin](https://jellyfin.org/) | Media server, LAN/VPN only 🎬 |

### 🔧 System

| Component | Description |
|---|---|
| [CloudNativePG](https://cloudnative-pg.io/) | PostgreSQL operator |
| [Reloader](https://github.com/stakater/Reloader) | Auto-restart on config/secret changes |
| [local-path-provisioner](https://github.com/rancher/local-path-provisioner) | NVMe-backed PersistentVolumes |
| [metrics-server](https://github.com/kubernetes-sigs/metrics-server) | Resource metrics for HPA and kubectl top |

## 📁 Repository Structure

```
kubernetes/
├── apps/                   # Application manifests, one folder per namespace
│   ├── cert-manager/       #   TLS certificate management
│   ├── cnpg-system/        #   PostgreSQL operator
│   ├── default/            #   echo
│   ├── flux-system/        #   Flux operator and instance
│   ├── kube-system/        #   Core services (cilium, coredns, storage)
│   ├── kritika/            #   AI pull request reviewer
│   ├── media/              #   Immich and Jellyfin
│   ├── monitoring/         #   Observability stack, Gatus, kromgo
│   └── network/            #   Ingress and DNS
├── components/             # Reusable Kustomize components (SOPS)
└── flux/                   # Flux system configuration
bootstrap/                  # Helmfile used to bootstrap the cluster
talos/                      # Talos config (topf.yaml) and machine config patches
.mise/tasks/                # mise tasks (mise run talos:apply, reconcile, …)
.kritika.yaml               # AI review rules (comment templates in .kritika/)
```

## 🔌 Networking

| Name | Address |
|---|---|
| Home LAN | `192.168.1.0/24` |
| Gateway | `192.168.1.1` |
| Kube API | `192.168.1.230` |
| Internal ingress | `192.168.1.231` |
| External ingress | `192.168.1.232` |
| DNS gateway | `192.168.1.233` |

## ☁️ Cloud Dependencies

| Service | Use | Cost |
|---|---|---|
| [Cloudflare](https://cloudflare.com) | Domain, DNS, tunnel | Free |
| [GitHub](https://github.com) | Repository, CI/CD, Actions | Free |
| [Discord](https://discord.com) | Alert notifications (Grafana + Gatus) | Free |
| | | **~$0/mo** |

## 🔄 CI/CD

| Workflow | Description |
|---|---|
| [Flux Local](https://github.com/Seegar99/home-ops/actions/workflows/flux-local.yaml) | HelmRelease and Kustomization validation |
| [YAML Lint](https://github.com/Seegar99/home-ops/actions/workflows/yaml-lint.yaml) | YAML syntax validation |
| [SOPS Validate](https://github.com/Seegar99/home-ops/actions/workflows/sops-validate.yaml) | Ensures secrets are properly encrypted |
| [Kubeconform](https://github.com/Seegar99/home-ops/actions/workflows/kubeconform.yaml) | Kubernetes manifest schema validation |
| [Renovate Config](https://github.com/Seegar99/home-ops/actions/workflows/renovate-validate.yaml) | Renovate configuration validation |
| [Labeler](https://github.com/Seegar99/home-ops/actions/workflows/labeler.yaml) | Labels PRs by the areas of the repo they touch |

## 🛠️ Tooling

| Tool | Purpose |
|---|---|
| [mise](https://mise.jdx.dev/) | Dev environment, CLI tool management and tasks |
| [topf](https://github.com/postfinance/topf) | Renders and applies the Talos machine config |
| [Renovate](https://www.mend.io/renovate) | Automated dependency updates (GitHub App) |
| [Claude Code](https://docs.anthropic.com/en/docs/claude-code) | AI-assisted cluster building and maintenance |

## 🤝 Acknowledgments

Built from the [onedr0p/cluster-template](https://github.com/onedr0p/cluster-template) with help from the [Home Operations](https://discord.gg/home-operations) community.

This cluster was built and is actively maintained with [Claude Code](https://docs.anthropic.com/en/docs/claude-code) — from initial Talos bootstrapping and Flux GitOps setup through application deployments, secret encryption, monitoring configuration, CI/CD pipelines, and ongoing troubleshooting. 🤖
