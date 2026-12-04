# 06 Close public SSH and unnecessary direct ports
Status: ready-for-human

Owner: Host operator. Depends on 01 and 05.

Verify private provisioning, database consumers and the independent recovery drill before removing public SSH and unused Docker publications. Keep explicit public application and Minecraft exceptions. Check cloud firewall and actual Docker forwarding behavior; absence of a router is not proof the backend port is closed.

Done when off-tailnet checks over IPv4 and IPv6 confirm no management, SSH or backing database access; admin SSH, public sites, private deployment and game connections still work. Add repeatable regression checks to the reboot and Dokploy upgrade runbook, including private routing denial and a recovery drill.
