# Build or reuse the private Host image alongside service builds

Status: needs-triage
Owner: Port Vulcan maintainer
Blocked by: 06

In [the CI orchestrator](../../../../.github/workflows/ci.yml), add a `host_image` job with `needs: changes`, alongside `astarte`, `iris` and `timescale_bootstrapped`. Its output is a verified Linode `private/<id>` for the exact image inputs. Production consumes the ID through the existing reusable Terraform workflow's `tf_vars` input. Keep builder state separate from the Production state lock so image preparation can run in parallel.

- Key the image by a hash of the build recipe and its locked inputs: Ubuntu base revision or explicit patch refresh, architecture, package pins and the Dokploy digest. Exclude service source, service image tags, runtime secrets, and the repository commit SHA. A reviewed refresh input allows rebuilding for upstream security updates even when scripts are unchanged.
- On a deploy, resolve the key against a durable key-to-ID record and verify that the private image is available in the target region. A hit skips all builder provisioning and capture. On a miss, a trusted push/dispatch builds once, tests fresh cloud-init and Host identity, then publishes the key and ID only after success. A retry reuses a successful capture. Remove temporary builders on failure; retain the previous usable image for rollback.
- Include image-input-only changes in Production deploy selection and `ci-gate`. An unrelated service push reuses the existing ID. A PR can validate the recipe and report whether a bake is needed without publishing an image. Failed required builds block Production before it can replace the Host. A new image ID is an explicit replacement in the Production plan.
- Verify the graph with service-only, image-only, combined, failed-bake and repeated-run cases. In the combined case, elapsed build time is set by the slower parallel branch plus orchestration overhead. Report CI wall time as well as VM replacement-to-healthy time.
