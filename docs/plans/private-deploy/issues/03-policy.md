# 03 Replace broad membership with explicit access
Status: ready-for-human

Owner: Tailnet maintainer. Depends on 01 before removing existing grants.

Inventory admin, application deploy, provisioning, resolver and cloud-to-homelab flows. Add explicit device tags and grants, preserve documented Wings/SFTP/game paths, and test policy before removing the member-to-all rule. Grants apply to destination and port, not HTTP hostnames: do not claim per-dashboard authorization on a shared listener. Use application credentials or a distinct private destination where privileges must differ.

Done when an authorized admin succeeds, an excluded member is denied management, and provisioning and deploy identities cannot exercise each other's privileges. Record whether excluded members should use the public destination for public Services: if all members receive the private wildcard, the private routing design must still serve public Services to them without granting dashboard access.
