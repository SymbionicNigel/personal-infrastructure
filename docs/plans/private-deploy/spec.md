# Private deployment for Port Vulcan

Keep Vulcan and Hendrix at their existing HTTPS URLs, accessible to authorized clients through Tailscale but not through public ingress. Keep public web and Minecraft available. Leave the public wildcard unchanged and use a private wildcard on the tailnet: adding a private Service needs a Traefik route, not a DNS change.

## Sequence and release gates

| Step | Owner | Release gate |
|---|---|---|
| [01 Recovery](issues/01-recovery.md) | Host operator | Fresh enrollment and recovery both work without relying on private DNS, CI or an existing tailnet session. |
| [02 Ingress proof](issues/02-ingress.md) | Host operator | On the deployed Dokploy release, public and private routing remain separate after recreation, reboot and upgrade rehearsal. |
| [03 Policy and identities](issues/03-policy.md) | Tailnet maintainer | Named admin and deploy flows work without member-to-all access. |
| [04 DNS and Hendrix pilot](issues/04-dns-pilot.md) | DNS and Host operators | One wildcard covers private Services; Hendrix works privately, public Services work from both networks. |
| [05 Private deployment and Vulcan](issues/05-ci-vulcan.md) | CI maintainer | A restricted runner can plan, apply and verify through the private API before the public dashboard route is removed. |
| [06 Close remaining exposure](issues/06-close-exposure.md) | Host operator | SSH and unnecessary direct ports are closed publicly; recovery and legitimate traffic still work. |
| [07 Optional posture](issues/07-posture.md) | Tailnet maintainer | A minimum client version distinguishes compliant from outdated human admin devices, or the pilot is explicitly skipped. |

Steps 01 and 02 can start independently. Do not cut over DNS, revoke the current access path, or upgrade the live Host just to find out whether the design works. A failed gate stops the rollout. Roll back the scoped change through the recovery path; do not restore public management as an automatic fallback.

**Non-goals:** changing the Pi or its subnet route, improving off-tailnet dashboard errors, adding a VPS or second proxy, renaming Services, imposing a client port suffix, or adopting Tailscale SSH as a prerequisite. Keep the current Layer boundaries and native application authentication.
