# Choose one optimization, or keep the current design

Status: needs-triage
Owner: Port Vulcan maintainer
Blocked by: 01

Use the phase budget and [decision rule](../spec.md). The goal is a full replacement in <300 seconds, not just a faster installer. Confirm the approval policy and maximum recurring cost. For each candidate, sum non-overlapping critical-path intervals including restore, queueing, and health verification; mark unknowns explicitly. If the remaining work alone exceeds the budget, reject that candidate as a standalone solution.

Acceptance:
- Compare unchanged cloud-init, a targeted bootstrap change (including StackScript only if it changes the critical path), and a disposable cache volume. Quote the measured upper bound on savings for each; label any estimate and include attachment/verification overhead and regional monthly price for storage.
- Record one recommendation or “neither,” its owner, and why it beats the simpler alternative. If evidence is insufficient, name the missing measurement rather than approving a rollout.
- For any proposed change, specify a like-for-like cold/warm comparison on a disposable Host or an already scheduled replacement, healthy Stack endpoint as finish line, and rollback to the current cold bootstrap and tested archive restore. No paid test or production change without approval.
- Check ordering against the [Production Host resource](../../../../linode/modules/dokploy/main.tf) at the revision being deployed. A StackScript must not rerun the cloud-init installer or declare success just because the API key exists: [later setup still configures backup tooling and the firewall](../../../../linode/modules/dokploy/user_data.sh). A volume attachment that depends on the completed Host cannot accelerate an installer that Terraform waits for *inside* Host creation. If the proposed cache is unavailable until after the slow phase, rule it out.
