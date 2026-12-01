# Replace and restore the Dokploy VM

Use this runbook when a reviewed Production plan replaces the existing VM.

1. **Before replacement:** check the effective `DOKPLOY_VERSION` for the
   replacement ([Production default](../../linode/environments/production/variables.tf),
   unless overridden). If the existing host needs an upgrade, retain its
   pre-upgrade archive and upgrade it first. Confirm the running version
   matches the replacement, then run the existing **Web Server** backup with
   encryption keys included. Record the exact successful S3 object under
   `control-plane/` before provisioning proceeds.
2. **After Production succeeds:** open the replacement dashboard. **dokploy / plan**
   runs automatically as a preview. A fresh dashboard may not recognize the
   managed key yet; leave **dokploy / apply** waiting while you restore.
3. **Restore in the UI.** Sign in to the replacement dashboard with the
   bootstrap administrator. In **Web Server → Backups → Restore Backup**, select
   **Restore from infra-backups** and the exact archive from step 1.
   Wait for Dokploy's restore result. If the outcome is unclear, inspect it
   before starting another restore.
4. **Approve `dokploy / apply` after confirming the restore.** Apply checks the
   managed key on the replacement host and runs Terraform against the current
   dashboard. A restore between preview and approval needs no second preview.

Keep the source archive until a post-recovery backup has been proven usable.

[Dokploy's native backup and restore guide](https://docs.dokploy.com/docs/core/backups)
