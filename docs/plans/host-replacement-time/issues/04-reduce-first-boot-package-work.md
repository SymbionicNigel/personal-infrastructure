# Reduce first-boot package work

Status: ready-for-human
Owner: Port Vulcan maintainer
Blocked by: 03

Target the 84-second apt transaction first. The second took only 2s. Both were observed on the [#93 replacement](https://github.com/SymbionicNigel/personal-infrastructure/actions/runs/46687626823/job/142789161649); 86s is the measured package time, not a guaranteed wall-clock saving. This item can proceed without resolving SSH wait attribution across older deploys.

Acceptance:
- For Ubuntu 24.04 and each eligible candidate from 03, compare stock and freshly patched images using the same native security-update policy in both runs. Record per-OS package time and VM creation-through-readiness time on the same Host type and region. The 84s Jammy upgrade is historical context, not a baseline to substitute for an unmeasured OS.
- If it primarily upgrades/configures packages, plan a comparison with a fresh package-only base image; if transfers dominate, compare cached downloads including retrieval and verification overhead. Do not skip current security updates or bake in Host identity, credentials, or runtime state.
- On the next approved comparison, record first-boot package seconds and net bootstrap wall-clock seconds saved separately, on the same SSH path. Account for any increase in image provisioning time. Report partial savings against the 86s baseline without requiring this item alone to deliver the five-minute outcome.
