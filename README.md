<div align="center">

<img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/kubernetes.svg" width="120" alt="Kubernetes" />

# home-ops

### ☸️ A GitOps-driven homelab on one tiny box

_Talos Linux • Flux • Cilium • Envoy Gateway, all on a single Beelink mini-PC_ ⚡

<br/>

[![Talos](https://img.shields.io/endpoint?url=https%3A%2F%2Fkromgo.colinpobrien.com%2Fbadges%2Ftalos_version%3Fformat%3Dshields&style=for-the-badge&logo=talos&logoColor=white&color=FF7300)](https://www.talos.dev/)&nbsp;
[![Kubernetes](https://img.shields.io/endpoint?url=https%3A%2F%2Fkromgo.colinpobrien.com%2Fbadges%2Fkubernetes_version%3Fformat%3Dshields&style=for-the-badge&logo=kubernetes&logoColor=white&color=326CE5)](https://kubernetes.io/)&nbsp;
[![Flux](https://img.shields.io/endpoint?url=https%3A%2F%2Fkromgo.colinpobrien.com%2Fbadges%2Fflux_version%3Fformat%3Dshields&style=for-the-badge&logo=flux&logoColor=white&color=5468FF)](https://fluxcd.io/)&nbsp;
[![Renovate](https://img.shields.io/badge/renovate-enabled-1A1F6C?style=for-the-badge&logo=renovatebot&logoColor=white)](https://github.com/renovatebot/renovate)

[![Status Page](https://img.shields.io/badge/status-online-2ea44f?style=for-the-badge&logo=statuspage&logoColor=white)](https://status.colinpobrien.com)&nbsp;
[![Last Commit](https://img.shields.io/github/last-commit/Seegar99/home-ops?style=for-the-badge&logo=github&logoColor=white&color=24292e)](https://github.com/Seegar99/home-ops/commits/main)

[![Age](https://img.shields.io/endpoint?url=https%3A%2F%2Fkromgo.colinpobrien.com%2Fbadges%2Fcluster_age_days%3Fformat%3Dshields&style=flat-square&label=age)](https://github.com/Seegar99/home-ops)&nbsp;
[![Uptime](https://img.shields.io/endpoint?url=https%3A%2F%2Fkromgo.colinpobrien.com%2Fbadges%2Fcluster_uptime_days%3Fformat%3Dshields&style=flat-square&label=uptime)](https://github.com/Seegar99/home-ops)&nbsp;
[![Nodes](https://img.shields.io/endpoint?url=https%3A%2F%2Fkromgo.colinpobrien.com%2Fbadges%2Fcluster_node_count%3Fformat%3Dshields&style=flat-square&label=nodes)](https://github.com/Seegar99/home-ops)&nbsp;
[![Pods](https://img.shields.io/endpoint?url=https%3A%2F%2Fkromgo.colinpobrien.com%2Fbadges%2Fcluster_pod_count%3Fformat%3Dshields&style=flat-square&label=pods)](https://github.com/Seegar99/home-ops)&nbsp;
[![CPU](https://img.shields.io/endpoint?url=https%3A%2F%2Fkromgo.colinpobrien.com%2Fbadges%2Fcluster_cpu_usage%3Fformat%3Dshields&style=flat-square&label=cpu)](https://github.com/Seegar99/home-ops)&nbsp;
[![Memory](https://img.shields.io/endpoint?url=https%3A%2F%2Fkromgo.colinpobrien.com%2Fbadges%2Fcluster_memory_usage%3Fformat%3Dshields&style=flat-square&label=memory)](https://github.com/Seegar99/home-ops)&nbsp;
[![Alerts](https://img.shields.io/endpoint?url=https%3A%2F%2Fkromgo.colinpobrien.com%2Fbadges%2Fcluster_alert_count%3Fformat%3Dshields&style=flat-square&label=alerts)](https://status.colinpobrien.com)

</div>

---

## 📖 Overview

This repo **is** the cluster. Every app, secret and piece of infrastructure is declared here and continuously reconciled by [Flux](https://fluxcd.io/). If it's not in Git, it doesn't exist.

- 🔒 **Immutable OS:** [Talos Linux](https://www.talos.dev/). No SSH, no shell, just an API.
- 🔁 **GitOps:** push to `main` and Flux makes it so.
- 🤐 **Encrypted secrets:** [SOPS](https://github.com/getsops/sops) + [age](https://github.com/FiloSottile/age), committed safely alongside everything else.
- 🚪 **Zero open ports:** all public traffic arrives through a Cloudflare Tunnel.
- 🤖 **Hands-off updates:** [Renovate](https://github.com/renovatebot/renovate) opens PRs, CI validates them.

Bootstrapped from [onedr0p/cluster-template](https://github.com/onedr0p/cluster-template).

## 🚀 Apps

<table>
  <tr>
    <td align="center" width="140"><a href="https://jellyfin.org/"><img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/jellyfin.svg" width="56"/><br/><b>Jellyfin</b></a><br/><sub>Media server</sub></td>
    <td align="center" width="140"><a href="https://immich.app/"><img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/immich.svg" width="56"/><br/><b>Immich</b></a><br/><sub>Photo library</sub></td>
    <td align="center" width="140"><a href="https://status.colinpobrien.com"><img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/gatus.svg" width="56"/><br/><b>Gatus</b></a><br/><sub>Status page</sub></td>
    <td align="center" width="140"><a href="https://grafana.com/"><img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/grafana.svg" width="56"/><br/><b>Grafana</b></a><br/><sub>Dashboards</sub></td>
    <td align="center" width="140"><a href="https://prometheus.io/"><img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/prometheus.svg" width="56"/><br/><b>Prometheus</b></a><br/><sub>Metrics + alerts</sub></td>
    <td align="center" width="140"><a href="https://grafana.com/oss/loki/"><img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/loki.svg" width="56"/><br/><b>Loki</b></a><br/><sub>Logs</sub></td>
  </tr>
</table>

## 🏗️ Architecture

```mermaid
flowchart LR
    user([🌍 Internet]) --> cf[☁️ Cloudflare<br/>DNS + Tunnel]
    cf --> ext[Envoy Gateway<br/><i>external</i>]
    lan([🏠 Home LAN]) --> kgw[k8s-gateway<br/><i>split-horizon DNS</i>]
    lan --> int[Envoy Gateway<br/><i>internal</i>]

    subgraph cluster [☸️ beelink · Talos + Cilium]
        ext --> jellyfin[🎬 Jellyfin]
        ext --> immich[📸 Immich]
        ext --> gatus[✅ Gatus]
        ext --> kromgo[🏷️ Kromgo]
        int --> grafana[📊 Grafana]
        kgw -.-> int
    end

    git[(🐙 GitHub)] -- Flux --> cluster
    cluster -- external-dns --> cf
    cluster -- unifi-dns --> unifi[📡 UniFi DNS]
```

Public traffic flows through a [Cloudflare Tunnel](https://developers.cloudflare.com/cloudflare-one/connections/connect-networks/) into [Envoy Gateway](https://gateway.envoyproxy.io/) via the Kubernetes Gateway API. **No ports are opened on the home network.** On the LAN, [k8s-gateway](https://github.com/ori-edge/k8s_gateway) and [external-dns](https://github.com/kubernetes-sigs/external-dns) (with a UniFi webhook) resolve the same hostnames to internal addresses.

## 🖥️ Hardware

<table>
  <tr>
    <td>
      <b>Beelink EQi12</b><br/>
      <sub>Single node · control plane + worker</sub>
    </td>
    <td>

| | |
|---|---|
| 🧠 **CPU** | Intel Core i5-1235U (10C/12T, up to 4.4GHz) |
| 💾 **RAM** | 24GB LPDDR5 |
| 💽 **Storage** | 500GB NVMe SSD |
| 🔌 **Network** | Dual Gigabit LAN, WiFi 6 |
| 🐧 **OS** | Talos Linux (Intel i915 + microcode extensions) |

</td>
  </tr>
</table>

## ⚙️ Stack

<details open>
<summary><b>🧱 Core</b></summary>

| | Component | Purpose |
|:-:|---|---|
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/talos.svg" width="24"/> | [Talos Linux](https://www.talos.dev/) | Immutable Kubernetes OS, configured with [topf](https://github.com/postfinance/topf) |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/flux-cd.svg" width="24"/> | [Flux](https://fluxcd.io/) | GitOps reconciliation via the Flux Operator |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/cilium.svg" width="24"/> | [Cilium](https://cilium.io/) | eBPF CNI, kube-proxy replacement, L2 announcements |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/coredns.svg" width="24"/> | [CoreDNS](https://coredns.io/) | Cluster DNS |
| 🔐 | [SOPS](https://github.com/getsops/sops) + [age](https://github.com/FiloSottile/age) | Secrets encrypted in Git |

</details>

<details>
<summary><b>🌐 Networking</b></summary>

| | Component | Purpose |
|:-:|---|---|
| 🚪 | [Envoy Gateway](https://gateway.envoyproxy.io/) | Gateway API ingress (internal + external) |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/cloudflare.svg" width="24"/> | [cloudflared](https://github.com/cloudflare/cloudflared) | Zero-trust tunnel for public access |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/cloudflare.svg" width="24"/> | [external-dns](https://github.com/kubernetes-sigs/external-dns) (Cloudflare) | Public DNS records |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/unifi.svg" width="24"/> | [external-dns](https://github.com/kubernetes-sigs/external-dns) + [UniFi webhook](https://github.com/home-operations/external-dns-unifi-webhook) | Local DNS records on the UniFi gateway |
| 🧭 | [k8s-gateway](https://github.com/ori-edge/k8s_gateway) | Split-horizon DNS |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/cert-manager.svg" width="24"/> | [cert-manager](https://cert-manager.io/) | Let's Encrypt TLS certificates |

</details>

<details>
<summary><b>📊 Observability</b></summary>

| | Component | Purpose |
|:-:|---|---|
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/prometheus.svg" width="24"/> | [kube-prometheus-stack](https://github.com/prometheus-community/helm-charts) | Prometheus, Alertmanager, Grafana and Discord alerts |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/loki.svg" width="24"/> | [Loki](https://grafana.com/oss/loki/) | Log aggregation |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/alloy.svg" width="24"/> | [Alloy](https://grafana.com/oss/alloy/) | Telemetry collection |
| <img src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/gatus.svg" width="24"/> | [Gatus](https://gatus.io/) | Endpoint monitoring at [status.colinpobrien.com](https://status.colinpobrien.com) |
| 🏷️ | [Kromgo](https://github.com/home-operations/kromgo) | Powers the live badges at the top of this page |
| 🛡️ | [Trivy Operator](https://aquasecurity.github.io/trivy-operator/) | Container vulnerability scanning |

</details>

<details>
<summary><b>🔧 System</b></summary>

| | Component | Purpose |
|:-:|---|---|
| 💽 | [local-path-provisioner](https://github.com/rancher/local-path-provisioner) | NVMe-backed PersistentVolumes |
| ♻️ | [Reloader](https://github.com/stakater/Reloader) | Restarts pods when ConfigMaps or Secrets change |
| 📈 | [metrics-server](https://github.com/kubernetes-sigs/metrics-server) | Resource metrics for `kubectl top` and HPA |

</details>

## 📁 Repository Structure

```
📦 home-ops
├── ☸️ kubernetes
│   ├── apps/                 # one folder per namespace
│   │   ├── cert-manager/     #   TLS
│   │   ├── default/          #   echo
│   │   ├── flux-system/      #   Flux operator + instance
│   │   ├── kube-system/      #   cilium, coredns, storage, reloader
│   │   ├── media/            #   jellyfin, immich
│   │   ├── monitoring/       #   prometheus, grafana, loki, gatus, kromgo
│   │   └── network/          #   envoy, cloudflared, dns
│   ├── components/           # reusable Kustomize components
│   └── flux/                 # Flux entrypoint
├── 🐧 talos/                 # topf config, patches, encrypted secrets
└── 🧰 scripts/               # helper scripts
```

## 🔌 Network

| Name | Address |
|---|---|
| 🏠 Home LAN | `192.168.1.0/24` |
| 🚪 Gateway | `192.168.1.1` |
| ☸️ Kube API | `192.168.1.230` |
| 🔒 Internal ingress | `192.168.1.231` |
| 🌍 External ingress | `192.168.1.232` |
| 🧭 DNS gateway | `192.168.1.233` |

## 🔄 CI/CD

Every PR gets validated before Flux ever sees it:

| Workflow | What it checks |
|---|---|
| [![Flux Local](https://img.shields.io/github/actions/workflow/status/Seegar99/home-ops/flux-local.yaml?style=flat-square&label=flux-local&logo=flux&logoColor=white)](https://github.com/Seegar99/home-ops/actions/workflows/flux-local.yaml) | HelmReleases and Kustomizations render cleanly |
| [![Kubeconform](https://img.shields.io/github/actions/workflow/status/Seegar99/home-ops/kubeconform.yaml?style=flat-square&label=kubeconform&logo=kubernetes&logoColor=white)](https://github.com/Seegar99/home-ops/actions/workflows/kubeconform.yaml) | Manifest schema validation |
| [![SOPS](https://img.shields.io/github/actions/workflow/status/Seegar99/home-ops/sops-validate.yaml?style=flat-square&label=sops&logo=letsencrypt&logoColor=white)](https://github.com/Seegar99/home-ops/actions/workflows/sops-validate.yaml) | No unencrypted secrets slip through |
| [![YAML Lint](https://img.shields.io/github/actions/workflow/status/Seegar99/home-ops/yaml-lint.yaml?style=flat-square&label=yamllint&logo=yaml&logoColor=white)](https://github.com/Seegar99/home-ops/actions/workflows/yaml-lint.yaml) | YAML syntax and style |
| [![Renovate](https://img.shields.io/github/actions/workflow/status/Seegar99/home-ops/renovate-validate.yaml?style=flat-square&label=renovate-config&logo=renovatebot&logoColor=white)](https://github.com/Seegar99/home-ops/actions/workflows/renovate-validate.yaml) | Renovate config is valid |
| [![Labeler](https://img.shields.io/github/actions/workflow/status/Seegar99/home-ops/labeler.yaml?style=flat-square&label=labeler&logo=github&logoColor=white)](https://github.com/Seegar99/home-ops/actions/workflows/labeler.yaml) | Auto-labels PRs by area |

## ☁️ Cloud Dependencies

| Service | Use | Cost |
|---|---|---|
| [Cloudflare](https://cloudflare.com) | Domain, DNS, tunnel | Free |
| [GitHub](https://github.com) | Repo, Actions, Renovate | Free |
| [Discord](https://discord.com) | Alert notifications | Free |
| | | **~$0/mo** 💸 |

## 🛠️ Tooling

| Tool | Purpose |
|---|---|
| [mise](https://mise.jdx.dev/) | Pins every CLI (flux, talosctl, sops, …) per-repo |
| [Renovate](https://github.com/renovatebot/renovate) | Automated dependency PRs |
| [Claude Code](https://docs.anthropic.com/en/docs/claude-code) | AI pair-operator for building and maintaining the cluster |

## 🤝 Acknowledgments

Huge thanks to [onedr0p/cluster-template](https://github.com/onedr0p/cluster-template) and the [Home Operations](https://discord.gg/home-operations) community. Browse more clusters like this one at [kubesearch.dev](https://kubesearch.dev/).

This cluster was built and is actively maintained with [Claude Code](https://docs.anthropic.com/en/docs/claude-code), from the first Talos bootstrap through GitOps setup, app deployments, secret encryption, monitoring, CI and late-night troubleshooting. 🤖

<div align="center">

---

<sub>Made with ☕ and `kubectl` · ⭐ the repo if it helped you</sub>

</div>
