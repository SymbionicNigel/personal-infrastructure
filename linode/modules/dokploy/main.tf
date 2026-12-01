terraform {
  required_providers {
    linode = {
      source  = "linode/linode"
      version = "4.10.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.9"
    }
    null = {
      source  = "hashicorp/null"
      version = "~> 3.3"
    }
    time = {
      source  = "hashicorp/time"
      version = "~> 0.14"
    }
  }
}

locals {
  instance_ip     = one(linode_instance.dokploy_main.ipv4)
  resource_prefix = replace(var.HOSTNAME_TLD, ".", "-")
}

resource "random_password" "dokploy_main_root_pass" {
  length           = 20
  min_lower        = 3
  min_upper        = 3
  min_numeric      = 3
  min_special      = 3
  override_special = "!#$%&*()-_=+[]{}<>:?"
}

resource "linode_sshkey" "dokploy_linode_ssh" {
  label   = "dokploy-ssh"
  ssh_key = chomp(file("${path.root}/id_ed25519.pub"))
}

resource "linode_instance" "dokploy_main" {
  booted           = true
  watchdog_enabled = true
  region           = var.region
  type             = "g6-standard-1" # minimum size to handle dokploy startup
  label            = "dokploy-main"
  backups_enabled  = false
  image            = "linode/ubuntu22.04"
  tags             = tolist(var.TAGS)
  alerts {
    cpu            = 90
    network_in     = 5
    network_out    = 5
    transfer_quota = 80
    io             = 10000
  }
  root_pass       = random_password.dokploy_main_root_pass.result
  authorized_keys = [linode_sshkey.dokploy_linode_ssh.ssh_key]

  metadata {
    user_data = base64encode("#cloud-config\n${yamlencode({
      users = [{
        name                = var.deploy_user
        shell               = "/bin/bash"
        groups              = ["sudo"]
        sudo                = "ALL=(ALL) NOPASSWD:ALL"
        lock_passwd         = true
        ssh_authorized_keys = [linode_sshkey.dokploy_linode_ssh.ssh_key]
      }]
      ssh_pwauth = false
      write_files = [{
        path        = "/var/lib/cloud/instance/dokploy-bootstrap"
        permissions = "0700"
        content = templatefile("${path.module}/user_data.sh", {
          HOSTNAME_TLD           = var.HOSTNAME_TLD
          DEPLOY_USER            = var.deploy_user
          DOKPLOY_ADMIN_EMAIL    = var.DOKPLOY_ADMIN_EMAIL
          DOKPLOY_ADMIN_PASSWORD = var.DOKPLOY_ADMIN_PASSWORD
          DOKPLOY_VERSION        = var.DOKPLOY_VERSION
        })
      }]
      runcmd = [["/var/lib/cloud/instance/dokploy-bootstrap"]]
    })}")
  }
}

resource "terraform_data" "bootstrap" {
  triggers_replace = [linode_instance.dokploy_main.id, sha256(var.backup.access_key)]

  connection {
    type        = "ssh"
    host        = local.instance_ip
    user        = var.deploy_user
    private_key = file("${path.root}/id_ed25519")
    timeout     = "15m"
  }

  provisioner "remote-exec" {
    inline = [
      "set -eu",
      "sudo -n cloud-init status --wait",
      "sudo -n test -s /root/.dokploy-api-key"
    ]
  }

  provisioner "local-exec" {
    interpreter = ["bash", "-c"]
    environment = {
      REGISTER_DESTINATION = file("${path.module}/register-restore-destination.sh")
      DESTINATION = jsonencode({
        name            = "Restore from infra-backups"
        provider        = "Other"
        bucket          = var.backup.bucket
        region          = var.region
        endpoint        = var.backup.endpoint
        accessKey       = var.backup.access_key
        secretAccessKey = var.backup.secret_key
        additionalFlags = []
      })
    }
    command = <<-EOT
      set -euo pipefail
      umask 077
      printf %s "$DESTINATION" | ssh -o BatchMode=yes -o StrictHostKeyChecking=accept-new \
        -o HostKeyAlias=dokploy-${linode_instance.dokploy_main.id} -o UserKnownHostsFile=~/.ssh/known_hosts_dokploy \
        -i "${path.root}/id_ed25519" ${var.deploy_user}@${local.instance_ip} \
        "$REGISTER_DESTINATION" > "${path.root}/.dokploy-api-key"
    EOT
  }
}
