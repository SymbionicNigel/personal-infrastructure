# 02 Prove isolated HTTPS ingress before selecting the wiring
Status: ready-for-human

Owner: Host operator. No dependencies.

The `:443` in [the Dokploy module](../../../../linode/modules/dokploy/dns01.tf) is a container listener, not proof of a host-address binding. The same module notes that updating Traefik's environment recreates the container; a manual rebind is not sufficient.

In a disposable fixture matching the installed Dokploy release (repo default v0.31.6), inspect actual host publication, not just Traefik listener configuration. Prefer durable address-specific publication if supported. Otherwise evaluate directing tailnet-destination TCP 443 to a separate private entrypoint internally. Keep that alternate port inaccessible directly, account for UDP 443 and check for Dokploy-generated dashboard routes. No second proxy or changes to the Pi.

Done when a private canary responds only on private ingress; public IPv4 and IPv6 requests using its real hostname never reach it. Public HTTPS/HTTP3 remains functional, and removing private wiring stops private access rather than exposing it. Repeat after Traefik recreation, reboot and an upgrade rehearsal. Record the working configuration owner and evidence, or stop before live changes.
