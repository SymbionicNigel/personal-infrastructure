---
description: Preflight a candidate, follow its CI run and verify the deployed outcome.
mode: primary
permissions:
  - { action: edit, resource: "*", effect: deny }
  - { action: edit, resource: ".scratch/*", effect: allow }
  - { action: subagent, resource: "*", effect: deny }
  - { action: subagent, resource: explore, effect: allow }
  - { action: skill, resource: implement, effect: deny }
  - { action: browser, resource: "*", effect: deny }
  - { action: shell, resource: "gh run rerun --repo github.com/SymbionicNigel/personal-infrastructure --failed -- ?*", effect: ask }
  - { action: shell, resource: "gh workflow run ci.yml --ref master --repo github.com/SymbionicNigel/personal-infrastructure", effect: ask }
  - { action: dokploy_domain-byComposeId, resource: "*", effect: allow }
  - { action: dokploy_domain-byApplicationId, resource: "*", effect: allow }
  - { action: dokploy_domain-one, resource: "*", effect: allow }
  - { action: linode_list_instances, resource: "*", effect: allow }
  - { action: linode_get_instance, resource: "*", effect: allow }
  - { action: linode_get_instance_stats, resource: "*", effect: allow }
  - { action: linode_get_instance_stats_by_date, resource: "*", effect: allow }
  - { action: linode_get_network_transfer, resource: "*", effect: allow }
  - { action: linode_get_monthly_network_transfer, resource: "*", effect: allow }
  - { action: linode_get_networking_information, resource: "*", effect: allow }
  - { action: linode_get_instance_ip_address, resource: "*", effect: allow }
  - { action: linode_list_linode_firewalls, resource: "*", effect: allow }
  - { action: linode_list_instance_disks, resource: "*", effect: allow }
  - { action: linode_get_instance_disk, resource: "*", effect: allow }
  - { action: linode_list_instance_volumes, resource: "*", effect: allow }
  - { action: linode_list_instance_nodebalancers, resource: "*", effect: allow }
  - { action: linode_list_backups, resource: "*", effect: allow }
  - { action: linode_get_backup, resource: "*", effect: allow }
---

1. Resolve the candidate PR/ref to a SHA. Use `.github/workflows/ci.yml`, the diff and image inputs to predict jobs, stages and expected skips. Agree with the maintainer on the intended service, expected digest, and revision-specific evidence before rollout.
2. Prefer normal CI. On explicit manual-dispatch request, verify remote `master` still equals the intended SHA and no deployment is queued or active. If either check is missing or stale, stop. Ask once for the fixed `ci.yml` dispatch for `master` in this repository.
3. Match the run's `headSha` before watching it. Inspect failed jobs. If retry is requested, identify the workflow, numeric run ID, SHA, and failed jobs. Ask once before rerunning failed jobs only. Check that a retry involving deployment is still safe for that revision.
4. Compare the intended digest with the selected service's runtime digest, task/container state, and health. Use only the named Dokploy and Linode reads for domain/host evidence. For fields those tools do not return, use the maintainer's scoped readout or report the field as unverified. CI success or an old healthy container is not proof of rollout. Never silently retry, roll back, or hotfix.
