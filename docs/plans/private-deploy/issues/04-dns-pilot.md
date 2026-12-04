# 04 Pilot wildcard split DNS and Hendrix
Status: ready-for-human

Owners: DNS operator (resolution), Host operator (routing). Depends on 01–03.

Place a tailnet-only resolver on existing infrastructure, not on the Pi, reachable by stable address without the DNS it serves. Configure one restricted DNS suffix and a private web wildcard, leaving the public zone unchanged. Inventory apex, game destinations, explicit names, non-address records and ACME challenges before overriding the zone. Preserve their intended answers and avoid forwarding loops. Use normal DNS-01 certificates with scoped credentials.

Pilot on a test client before tailnet-wide rollout. Done when Hendrix has trusted, portless HTTPS for an admin and no public backend response; public apps work on and off the tailnet, including for non-admin clients; Minecraft and certificate issuance/renewal still work. Check A and AAAA, resolver outage and restart. A second private canary must require a routing change only. If the DNS pilot fails, withdraw the split rule and leave private ingress closed publicly.
