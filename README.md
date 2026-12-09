<div align="center">

# Oracle Ops

GitOps-managed Kubernetes homelab on the Oracle Cloud Always Free tier.

[![Status](https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fstatus.fossindia.ovh%2Fsummary.json&query=%24.page.status&label=status)](https://status.fossindia.ovh)
[![Uptime](https://img.shields.io/badge/dynamic/regex?url=https%3A%2F%2Fstatus.fossindia.ovh&search=%28%5B0-9.%5D%2B%25%29%20uptime&replace=%241&label=uptime%20%2830d%29)](https://status.fossindia.ovh)

[Start page](https://start.oci.fossindia.ovh) · [Status page](https://status.fossindia.ovh)

</div>

## Overview

- **Cluster:** a single Talos Linux control-plane node (Ampere A1) on Oracle
  Cloud, with its OCI infrastructure managed by OpenTofu.
- **GitOps:** Flux reconciles everything under [`k8s/`](k8s/), with
  [Flux Operator](https://fluxoperator.dev) managing the controller lifecycle.
  Renovate keeps charts and images up to date.
- **Ingress:** OCI Network Load Balancer → Envoy Gateway, with CrowdSec WAF on
  every route and authentik for single sign-on.
- **Storage:** TopoLVM local volumes, [HostDZire NFS over Tailscale](docs/operations/storage-benchmark.md)
  on the NixOS VPS `hostdzire6tb`
  for media, Garage S3 behind Traefik on the same VPS, CloudNativePG for databases, and VolSync restic configuration backups.
- **Observability:** VictoriaMetrics, Grafana and Fluent Bit. Public Instatus page at
  [status.fossindia.ovh](https://status.fossindia.ovh).
- **Apps:** Silo, Audiobookshelf, the arr stack, Seerr, [Homepage](https://start.oci.fossindia.ovh) and
  LibreSpeed. [Bookings DEV](https://bookings-dev.oci.fossindia.ovh) is an owner-only
  sample catalog using Go, PostgreSQL and Temporal durable timers. It has no live
  bookings, payments, provider calls or email; its DEV database has no backups.

## Tech stack

<table>
  <tr>
    <td align="center" width="120"><a href="https://www.oracle.com/cloud/free/"><img src="docs/assets/logos/oracle-cloud.svg" alt="Oracle Cloud" height="48"></a><br>Oracle Cloud</td>
    <td align="center" width="120"><a href="https://opentofu.org"><picture><source media="(prefers-color-scheme: dark)" srcset="docs/assets/logos/opentofu-dark.svg"><img src="docs/assets/logos/opentofu.svg" alt="OpenTofu" height="48"></picture></a><br>OpenTofu</td>
    <td align="center" width="120"><a href="https://www.talos.dev"><img src="docs/assets/logos/talos.svg" alt="Talos" height="48"></a><br>Talos</td>
    <td align="center" width="120"><a href="https://kubernetes.io"><img src="docs/assets/logos/kubernetes.svg" alt="Kubernetes" height="48"></a><br>Kubernetes</td>
    <td align="center" width="120"><a href="https://fluxcd.io"><img src="docs/assets/logos/flux.svg" alt="Flux" height="48"></a><br>Flux</td>
    <td align="center" width="120"><a href="https://helm.sh"><picture><source media="(prefers-color-scheme: dark)" srcset="docs/assets/logos/helm-dark.svg"><img src="docs/assets/logos/helm.svg" alt="Helm" height="48"></picture></a><br>Helm</td>
    <td align="center" width="120"><a href="https://getsops.io"><img src="docs/assets/logos/sops.svg" alt="SOPS" height="48"></a><br>SOPS</td>
  </tr>
  <tr>
    <td align="center" width="120"><a href="https://docs.renovatebot.com"><img src="docs/assets/logos/renovate.svg" alt="Renovate" height="48"></a><br>Renovate</td>
    <td align="center" width="120"><a href="https://cilium.io"><img src="docs/assets/logos/cilium.svg" alt="Cilium" height="48"></a><br>Cilium</td>
    <td align="center" width="120"><a href="https://gateway.envoyproxy.io"><img src="docs/assets/logos/envoy-gateway.svg" alt="Envoy Gateway" height="48"></a><br>Envoy Gateway</td>
    <td align="center" width="120"><a href="https://cert-manager.io"><img src="docs/assets/logos/cert-manager.svg" alt="cert-manager" height="48"></a><br>cert-manager</td>
    <td align="center" width="120"><a href="https://www.crowdsec.net"><img src="docs/assets/logos/crowdsec.svg" alt="CrowdSec" height="48"></a><br>CrowdSec</td>
    <td align="center" width="120"><a href="https://goauthentik.io"><img src="docs/assets/logos/authentik.svg" alt="authentik" height="48"></a><br>authentik</td>
  </tr>
  <tr>
    <td align="center" width="120"><a href="https://cloudnative-pg.io"><picture><source media="(prefers-color-scheme: dark)" srcset="docs/assets/logos/cloudnativepg-dark.svg"><img src="docs/assets/logos/cloudnativepg.svg" alt="CloudNativePG" height="48"></picture></a><br>CloudNativePG</td>
    <td align="center" width="120"><a href="https://github.com/topolvm/topolvm"><picture><source media="(prefers-color-scheme: dark)" srcset="docs/assets/logos/topolvm-dark.svg"><img src="docs/assets/logos/topolvm.svg" alt="TopoLVM" height="48"></picture></a><br>TopoLVM</td>
    <td align="center" width="120"><a href="https://volsync.readthedocs.io"><img src="docs/assets/logos/volsync.svg" alt="VolSync" height="48"></a><br>VolSync</td>
    <td align="center" width="120"><a href="https://victoriametrics.com"><img src="docs/assets/logos/victoriametrics.svg" alt="VictoriaMetrics" height="48"></a><br>VictoriaMetrics</td>
    <td align="center" width="120"><a href="https://grafana.com"><img src="docs/assets/logos/grafana.svg" alt="Grafana" height="48"></a><br>Grafana</td>
    <td align="center" width="120"><a href="https://fluentbit.io"><img src="docs/assets/logos/fluent-bit.svg" alt="Fluent Bit" height="48"></a><br>Fluent Bit</td>
  </tr>
  <tr>
    <td align="center" width="120"><a href="https://temporal.io"><img src="https://cdn.simpleicons.org/temporal" alt="Temporal" height="48"></a><br>Temporal</td>
    <td align="center" width="120"><a href="https://go.dev"><img src="https://cdn.simpleicons.org/go" alt="Go" height="48"></a><br>Go</td>
    <td align="center" width="120"><a href="https://react.dev"><img src="https://cdn.simpleicons.org/react" alt="React" height="48"></a><br>React</td>
  </tr>
</table>

## Repository layout

| Path                     | Contents                                                |
| ------------------------ | ------------------------------------------------------- |
| [`clusters/`](clusters/) | Talos machine config and OCI infrastructure per cluster |
| [`k8s/`](k8s/)           | Flux manifests: shared `base` and per-cluster overlays  |
| [`docs/`](docs/)         | Experiments, previous setups, runbooks and roadmap      |

## Security

The Talos and Kubernetes APIs are not exposed to the internet. They are reachable
at the node private IP `10.0.0.11`, which the Talos `siderolabs/tailscale` system
extension advertises as a Tailscale subnet route. Only the gateway Network Load
Balancer (HTTP/HTTPS) is public. See
[break-glass access](docs/operations/break-glass-access.md) if Tailscale fails.
