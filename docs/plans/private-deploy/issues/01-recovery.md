# 01 Prove enrollment and independent recovery
Status: ready-for-human

Owner: Host operator. No dependencies.

Rehearse on a disposable replacement: the [Production Layer](../../../../linode/environments/production/base.tf) currently uses SSH to enroll the Host, and the [Dokploy Layer](../../../../linode/environments/dokploy/host.tf) parses a numeric SSH address for `settings.updateServerIp`. Separate bootstrap access from the steady-state deploy path. Record the recovery steps and required credentials in the recovery guide, without recording secret values.

Done when a replacement can enroll with a fresh, short-lived credential, the intended numeric server address is preserved, and an operator can recover access with Tailscale and private DNS unavailable. Do not revoke existing enrollment keys until replacement is demonstrated; do not change Pi provisioning.
