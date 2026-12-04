# Shorten fresh Host replacement

Owner: Port Vulcan maintainer. Status: proposed, not approved for rollout.

**Outcome:** full Host replacement in **under 5 minutes** (strictly less than 300 seconds). Proposed clock: start when the operator initiates the replacement with a verified recovery archive available; stop when the new Host is serving the expected Stack over public HTTPS and the restored Dokploy control plane authenticates with the managed key. Count restore, approval, retries and queueing after the start; do not stop at Terraform success. Record preparation before the start separately. A same-Host update does not qualify.

**Feasibility:** in #93 the successful Production apply alone took 453 seconds, already 153 seconds over the entire budget before recovery and Stack deployment. Investigate the timed resource operations inside that apply first. Record the following inter-job gap separately; approval policy stays unchanged.

The [#93 Production apply](https://github.com/SymbionicNigel/personal-infrastructure/actions/runs/46687626823/job/142789161649) spent 302s in bootstrap. Use its package and Swarm timings to guide two parallel measurements on every eligible OS: [stock versus prepatched](issues/04-reduce-first-boot-package-work.md) and [cold versus preloaded Dokploy](issues/05-attribute-installer-time.md). Measure independent gains first and then their combined effect; don't count the same elapsed seconds twice.

## Decision rule

**Host OS scope:** [qualify Ubuntu 24.04 LTS](issues/02-upgrade-ubuntu-host-base.md) as the baseline, then [qualify CentOS Stream 10, Fedora Cloud and Fedora Server](issues/03-compare-fedora-family-host.md). Issue 03 establishes eligibility, not a winner. [Issue 06 selects the Host OS and optimizations](issues/06-choose-optimization.md) after the measurements in 04 and 05. Only then does CI target a particular image. Service container bases are unchanged.

**CI placement for the private image:** [Build or reuse the Host image alongside service builds](issues/07-parallel-host-image-build.md). The existing `changes` job fans out to the service workflows; the Host image follows that same path. Production Terraform consumes the verified `private/<id>` after the builds join. An unchanged recipe reuses the same image across commits and CI retries.

| If the dominant interval is… | Candidate and test |
| --- | --- |
| SSH/readiness retries or failed provisioning | Fix or verify the failure path first; neither storage nor another first-boot runner fixes an SSH race. |
| Repeated or unnecessarily serial first-boot setup | Compare simplifying current cloud-init with moving a specific task to a StackScript. A StackScript still runs on the new VM: demonstrate what work disappears or safely overlaps. Keep one owner per task and an explicit readiness signal. |
| Re-downloading the same large artifacts | Compare cold fetch with verifying/loading the same artifacts from a disposable Linode volume, including attach, mount and verification time. Compare minutes saved per expected replacement with monthly cost. An absent, empty or stale cache must be recoverable from trusted sources. |
| UI restore, approval, or work outside the Host | Leave the Host design alone; identify the operational delay separately. |

**Constraints/non-goals:** planning only. No production replacement for benchmarking, paid resource, data migration, change to security updates, or removal of recovery approval. A volume here means only a cache, not the source of truth for Docker, PostgreSQL, credentials, certificates or Dokploy. Keep the separate [Layer boundary](../../adr/0001-dokploy-layer-separate-root-module.md) and [version-matched backup/restore procedure](../../guides/dokploy-recovery.md).

**Plan done when:** [01](issues/01-attribute-apply-time.md) produces a phase budget with measured and unknown intervals, and [06](issues/06-choose-optimization.md) records whether a candidate can fit the full <300-second budget and the maintainer's cost ceiling. A future validation must time a real, successful replacement against the agreed start and finish; step timings alone do not establish success.
