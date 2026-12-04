# Shorten fresh Host replacement

Owner: Port Vulcan maintainer. Status: proposed, not approved for rollout.

**Outcome:** full Host replacement in **under 5 minutes** (strictly less than 300 seconds). Proposed clock: start when the operator initiates the replacement with a verified recovery archive available; stop when the new Host is serving the expected Stack over public HTTPS and the restored Dokploy control plane authenticates with the managed key. Count restore, approval, retries and queueing after the start; do not stop at Terraform success. Record preparation before the start separately. A same-Host update does not qualify.

**Feasibility:** in #93 the successful Production apply alone took 453 seconds, already 153 seconds over the entire budget before recovery and Stack deployment. The following 975-second gap is a separate obstacle. A human approval with no response-time bound precludes a guaranteed five-minute wall clock. Decide whether approval may move before the clock with automatic, fail-closed restore verification afterwards, or whether the target is for an attended replacement. Neither change is authorized here.

[Recent timings](../../research/host-replacement-timings.md) locate the large automated interval in Production apply, but do not show whether it is useful work, a retry, or waiting. Do not choose storage based on the length of a failed apply.

## Decision rule

| If the dominant interval is… | Candidate and test |
| --- | --- |
| SSH/readiness retries or failed provisioning | Fix or verify the failure path first; neither storage nor another first-boot runner fixes an SSH race. |
| Repeated or unnecessarily serial first-boot setup | Compare simplifying current cloud-init with moving a specific task to a StackScript. A StackScript still runs on the new VM: demonstrate what work disappears or safely overlaps. Keep one owner per task and an explicit readiness signal. |
| Re-downloading the same large artifacts | Compare cold fetch with verifying/loading the same artifacts from a disposable Linode volume, including attach, mount and verification time. Compare minutes saved per expected replacement with monthly cost. An absent, empty or stale cache must be recoverable from trusted sources. |
| UI restore, approval, or work outside the Host | Leave the Host design alone; identify the operational delay separately. |

**Constraints/non-goals:** planning only. No production replacement for benchmarking, paid resource, data migration, change to security updates, or removal of recovery approval. A volume here means only a cache, not the source of truth for Docker, PostgreSQL, credentials, certificates or Dokploy. Keep the separate [Layer boundary](../../adr/0001-dokploy-layer-separate-root-module.md) and [version-matched backup/restore procedure](../../guides/dokploy-recovery.md).

**Plan done when:** [01](issues/01-attribute-apply-time.md) produces a phase budget with measured and unknown intervals, and [02](issues/02-choose-optimization.md) records whether a candidate can fit the full <300-second budget and the maintainer's cost ceiling. A future validation must time a real, successful replacement against the agreed start and finish; step timings alone do not establish success.
