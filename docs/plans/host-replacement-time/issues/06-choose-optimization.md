# Choose the Host OS and optimizations from measurements

Status: needs-triage
Owner: Port Vulcan maintainer
Blocked by: 01, 04, 05

Use the phase budget and [decision rule](../spec.md). The goal is a full replacement in <300 seconds, not just a faster installer. Leave approval policy unchanged and confirm the maximum recurring cost before proposing paid resources. For each candidate, sum non-overlapping critical-path intervals including restore, queueing, and health verification; mark unknowns explicitly. If the remaining work alone exceeds the budget, reject that candidate as a standalone solution.

Acceptance:
- Compare the per-OS results from 04 and 05 on equal terms: stock replacement-to-healthy time, measured benefit and cost of preparation, recovery checks and maintenance burden. Select an OS and optimization set only when comparable evidence supports the choice. If a missing measurement could change it, record the gap and defer selection and CI integration.
- Use the same finish line for each trial: the expected Stack responds over public HTTPS and the restored Dokploy API accepts the managed key. The [deployment verifier](../../../../linode/environments/dokploy/verify-deploy.sh) counts running containers; that signal alone does not establish either outcome.
- Compare unchanged cloud-init, a targeted bootstrap change (including StackScript only if it changes the critical path), and a disposable cache volume. Quote the measured upper bound on savings for each; label any estimate and include attachment/verification overhead and regional monthly price for storage.
- Recommend the smallest set of changes with independent, worthwhile net savings, or neither. For each, name the owner and why it beats the simpler alternative. Test one variable at a time, then measure the combination against the same clock. Don't reject a useful incremental change merely because it cannot meet the target alone.
- For any proposed change, specify a like-for-like cold/warm comparison on a disposable Host or an already scheduled replacement, healthy Stack endpoint as finish line, and rollback to the current cold bootstrap and tested archive restore. No paid test or production change without approval.
- Check ordering against the [Production Host resource](../../../../linode/modules/dokploy/main.tf) at the revision being deployed. A StackScript must not rerun the cloud-init installer or declare success just because the API key exists: [later setup still configures backup tooling and the firewall](../../../../linode/modules/dokploy/user_data.sh). A volume attachment that depends on the completed Host cannot accelerate an installer that Terraform waits for *inside* Host creation. If the proposed cache is unavailable until after the slow phase, rule it out.
