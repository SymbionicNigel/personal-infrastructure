# Port Vulcan

Port Vulcan is the self-hosted infrastructure as a whole. Its Terraform Layers build one live system on a single cloud host.

## Language

**Port Vulcan**:
The live system as a whole. Vulcan is its Dokploy dashboard, not the name of the whole system.
_Avoid_: production (that names a Layer, not the system), the platform, the homelab

**Layer**:
A Terraform root configuration with its own backend and state, applied in sequence to build up Port Vulcan.
_Avoid_: environment, stage

### Layers

**Bootstrap Layer**:
The Layer that provisions the preconditions for applying and iterating the Production Layer.
_Avoid_: init, stage 0

**Production Layer**:
The primary Layer that provisions Port Vulcan's cloud infrastructure.
_Avoid_: prod (prod refers to the live system, never this Layer)

**Dokploy Layer**:
The Layer encompassing the systems and integrations that belong to the Dokploy instance itself.
_Avoid_: stage 2

### Runtime

**Host**:
The single Linode virtual machine that runs Dokploy and hosts the Stack. There is exactly one.
_Avoid_: server, box, node

**Stack**:
The full set of Services deployed together as one unit: locally via Docker Compose, and in Port Vulcan as a single Dokploy compose deployment.
_Avoid_: app, project, deployment

**Service**:
A single application or dependency that runs as part of the Stack (e.g. astarte, iris, janus, postgres). A Service may be *routed* (reachable at its own subdomain via a Traefik Host rule) or *backing* (internal-only) — "routed" is a property, not a separate kind.
_Avoid_: app, microservice
