# Compare CentOS Stream, Fedora Cloud and Fedora Server

Status: needs-triage
Owner: Port Vulcan maintainer
Blocked by: 02

Qualify CentOS Stream 10, Fedora Cloud and Fedora Server for measurement alongside the [Ubuntu 24.04 baseline](02-upgrade-ubuntu-host-base.md). This issue establishes which images can run the comparison; it does not rank or select them. Fedora CoreOS is outside this comparison.

Acceptance:
- Give each candidate a row recording its verified image source and edition, support horizon, Docker RPM availability, Dokploy support gaps and maintenance cost. Compare Fedora Cloud and Server on the same release. If a verified first-party artifact cannot be provisioned within the approved budget, record that blocker instead of substituting a generic Fedora image.
- For an approved trial, prove equivalent security updates, SELinux enforcement, firewall, SSH, Swarm, restore and public Stack readiness. Compare against the Ubuntu baseline with the same Host type, Dokploy digest and timing boundaries.
- Hand issues 04 and 05 the same candidate list, with a verified image ID for each eligible entry and a concrete reason for any exclusion. Mark untested candidates as untested, not slower. No permanent multi-distro production bootstrap.
