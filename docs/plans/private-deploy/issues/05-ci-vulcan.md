# 05 Move deployment and Vulcan to private ingress
Status: ready-for-human

Owner: CI maintainer. Depends on 04.

The [Dokploy Layer](../../../../linode/environments/dokploy/main.tf) reads the API during plan and calls `compose.deploy` during apply. The [hosted runner](../../../../.github/workflows/_terraform-apply.yml) therefore needs private connectivity before the first API read, not just for deployment.

Join the tailnet before the Dokploy Layer plan using protected GitHub Actions OIDC and an ephemeral deploy identity. Keep API authorization separate from runner enrollment; reserve provisioning and SSH privileges for the job that needs them. Inventory operator/MCP consumers and confirm whether any hooks exist outside the repo before changing visibility.

Done when a protected runner resolves Vulcan privately, completes plan, apply, deploy and health verification, then disconnects; an untrusted workflow cannot obtain equivalent access. Remove the public Vulcan route and repeat the workflow. Verify external access fails even using the real hostname at the public IP. If deploy fails, pause deployment and recover privately rather than reopening the dashboard.
