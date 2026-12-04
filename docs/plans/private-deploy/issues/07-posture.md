# 07 Pilot one human-admin posture check
Status: ready-for-human

Owner: Tailnet maintainer. Optional after 04; does not gate CI or SSH cutover.

If the current plan and admin clients support it without additional tooling, require a documented minimum Tailscale version on the human management grant. Check overlapping grants and preserve independent recovery. Do not apply the human rule to ephemeral CI or homelab machine identities.

Done when a compliant admin succeeds, an outdated admin device is denied management even via the private address, and CI, public apps and recovery are unaffected. If unsupported or unenforceable on the chosen shared listener, record why and skip rather than widening access or adding a new platform.
