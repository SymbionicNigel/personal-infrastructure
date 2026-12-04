# Reduce the installer interval after Docker is ready

Status: ready-for-human
Owner: Port Vulcan maintainer
Blocked by: 03

In #93, `dokploy-postgres` took ~14s from service creation to Swarm convergence; `dokploy` took ~102s. Measure the equivalent intervals for Ubuntu 24.04 and every eligible candidate from 03, in parallel with [package work](04-reduce-first-boot-package-work.md). For each OS keep package state fixed while varying Dokploy image availability, so prepatching is not credited to preloading.

Acceptance:
- Use the confirmed split as the baseline: ~71s before Dokploy container creation, 73ms to start, ~31s to converge after start. On an approved comparison hold Host type, image digest and readiness checks constant. Compare normal provisioning with the exact image already available, including the cost of making it available. Report the change in pre-create time, post-start convergence and end-to-end wall time separately.
- Use matching boot journal records and, if retained, Swarm service IDs to identify time spent transferring/extracting layers versus starting tasks, retries, readiness or other installer work. Treat time between markers as unattributed unless corroborated.
- For transfer-heavy work, compare digest-verified preloading or early pulls with stock cold pulls, including load/attach overhead. For task/readiness delays, target the actual dependency or retry rather than removing readiness checks. If markers are absent, specify the missing phase timers for the next already-planned replacement.
- Report measured net seconds saved on the bootstrap path; combine with apt/SSH changes only after verifying overlap on the same replacement-to-healthy clock. No live configuration changes or paid resources as part of attribution.
