# Commit messages

Always use Conventional Commits for commit messages, including amended commits
(for example, `fix(cpu): right-size workload reservations`).

# Code comments

Don't start files with a header comment describing the file or service. Put
that overview in the relevant README instead, and keep comments next to the
specific lines they explain.

# Node tooling

Use `pnx` instead of `npx` to run Node package binaries.

# Renovate configuration

Always validate `renovate.json5` after changing it, and fix any errors before
finishing:

```sh
pnx --allow-build=re2 --allow-build=core-js-pure --allow-build=dtrace-provider \
  --allow-build=protobufjs --package renovate \
  renovate-config-validator --strict renovate.json5
```

# Don't Create Docs or Markdown

Don't create your docs or md files unless asked, this is considered as AI slop.
But you can update md if information is outdated when you change something.

# Shared cluster application configuration

Oracle and Oracle-dev should run the same applications and normal application
configuration through the shared base. Put shared software, HelmRelease values,
and application storage integrations in base instead of duplicating them or
introducing different behavior in cluster overlays. Keep overlays limited to
settings that must differ between clusters. Running different application
software is an exception reserved for rare, explicitly intended testing; do not
introduce dev-only application differences by default.

Right now dev cluster is not active, so forget it.

# Status page and README

The public status page is Instatus at https://fossindia.instatus.com, served at
https://status.fossindia.ovh by the Cloudflare Worker in
https://github.com/navaneeth-dev/status. Link to status.fossindia.ovh. When a
user-facing service is added, renamed or removed, update its Instatus monitor
and component in the same change, and tell the user if you cannot do it
yourself. Keep the README's overview and tech stack logos in sync as well.

Before any operation that causes downtime, such as a Talos upgrade, node
reboot or prod network change, schedule an Instatus maintenance covering the
affected components and the expected window, and complete it once services
are verified healthy. If you cannot create it yourself, ask the user to do it
and wait for confirmation before starting.

Create one separate thread for Instatus maintenance coordination with explicit
`agent_mode: "low"`. This maintenance-specific requirement takes precedence
over general preferences for medium or other modes in new threads. Use another
mode only if the user explicitly overrides the mode for the Instatus thread;
do not treat a handoff's inferred preference as an override.

# Documentation

Keep the README a high-level overview. Put details under `docs/`: removed
experiments and why they failed in `docs/experiments/`, earlier homelab
editions in `docs/previous-setups/`, and runbooks in `docs/operations/`.

# Kubernetes resource sizing

- **Memory:** Set request equal to limit, sized from historical peaks plus
  headroom.
- **CPU:** Set a realistic request; leave CPU uncapped where bursts matter.

# Kubernetes access

The production Kubernetes context is configured through mise in
`clusters/prod/mise.toml`. It sets `KUBECONFIG` to
`clusters/prod/talos/kubeconfig`, while `kubectl` and other CLI tool versions
are inherited from the root `mise.toml`.

Run production Kubernetes commands from `clusters/prod` with mise:

```sh
cd clusters/prod
mise exec -- kubectl config current-context
```

Use this configuration when inspecting or verifying production deployments.
The repository root mise configuration does not set a cluster kubeconfig, so a
missing context there does not mean production cluster access is unavailable.
