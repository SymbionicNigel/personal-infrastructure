# Attribute the long Production applies

Status: ready-for-human
Owner: maintainer with GitHub Actions log access

Start from the [run/job IDs and filtered log command](../../../research/host-replacement-timings.md). Use existing records first; do not trigger a replacement. Separate VM creation/deletion, first SSH, cloud-init package work, Dokploy install/API readiness, post-bootstrap resources, restore/approval, and Stack readiness where observable.

Acceptance:
- Identify the VM create/replace action from a plan or apply trace for at least one incident. Distinguish completed replacement from attempted replacement; identify the last known phase of failed applies.
- Record timestamp deltas for the largest non-overlapping intervals on the relevant revision, with a short apply for comparison. Do not count setup, concurrent builds, or the approval gap as Host installation.
- For any missing split, specify the minimal phase-name/elapsed-time markers and health observation needed on the next already-planned replacement. No raw logs, credentials or shell tracing in the repo.
