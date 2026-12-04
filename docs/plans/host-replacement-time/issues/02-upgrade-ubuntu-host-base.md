# Upgrade the Ubuntu Host base during image qualification

Status: needs-triage
Owner: Port Vulcan maintainer

Qualify `linode/ubuntu24.04` as the [headless Ubuntu LTS baseline](../../../research/host-os-options.md) through the new Host image, not an in-place production upgrade. Keep the existing Host and known-good restore path available until the replacement is approved.

Acceptance:
- Record the selected LTS, official image ID, Docker package pins and unchanged Dokploy version. Include the OS revision in the CI image reuse key.
- Establish stock Ubuntu 24.04 timings on the agreed disposable Host type and region. Record VM creation, first boot and Stack readiness separately; use this baseline for the OS comparison before testing prepared images.
- Verify fresh identity/metadata, unattended security updates, firewall, Swarm, authenticated Dokploy, version-matched restore and public HTTPS. Retain the previous known-good image and archive. No live replacement for qualification.
