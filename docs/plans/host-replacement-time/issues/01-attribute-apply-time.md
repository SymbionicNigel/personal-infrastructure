# Attribute the long Production applies

Status: ready-for-human
Owner: maintainer with GitHub Actions log access

Compare the Production apply logs for [#74](https://github.com/SymbionicNigel/personal-infrastructure/actions/runs/46535816880/job/142263281033), [#88](https://github.com/SymbionicNigel/personal-infrastructure/actions/runs/46655714579/job/142674044932) and [#93](https://github.com/SymbionicNigel/personal-infrastructure/actions/runs/46687626823/job/142789161649). Use existing records first; do not trigger a replacement. Separate VM creation/deletion, first SSH, cloud-init package work, Dokploy install/API readiness, post-bootstrap resources, restore/approval, and Stack readiness where observable.

Acceptance:
- Identify the VM create/replace action from a plan or apply trace for at least one incident. Distinguish completed replacement from attempted replacement; identify the last known phase of failed applies.
- Record timestamp deltas for the largest non-overlapping intervals on the relevant revision, with a short apply for comparison. Do not count setup, concurrent builds, or the approval gap as Host installation.
- For any missing split, specify the minimal phase-name/elapsed-time markers and health observation needed on the next already-planned replacement. No raw logs, credentials or shell tracing in the repo.

Progress: #93 VM replacement confirmed. Bootstrap was the largest resource at 302s versus 117s for old VM deletion and new VM creation combined. Next: attribute those 302s to SSH, package transactions, Dokploy installation/startup and credential readiness using existing boot records. Do not benchmark a volume or change Tailscale ordering based on the outer wait.
