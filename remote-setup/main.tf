terraform {
  required_providers {
    null = {
      source  = "hashicorp/null"
      version = "~> 3.2"
    }
  }
}

variable "target_host" {
  description = "Target Ubuntu server IP"
  type        = string
  default     = "10.0.208.20"
}

variable "ssh_user" {
  description = "SSH kasutaja"
  type        = string
  default     = "kasutaja"
}

variable "ssh_private_key" {
  description = "SSH private key path"
  type        = string
  default     = "~/.ssh/id_ed25519"
}

resource "null_resource" "ubuntu_setup" {
  connection {
    type        = "ssh"
    host        = var.target_host
    user        = var.ssh_user
    private_key = file(var.ssh_private_key)
  }

  provisioner "remote-exec" {
    inline = [
      "echo '=== Connected to server ==='",
      "hostname",
      "uname -a",
      "echo 'done'"
    ]
  }
}

output "connection_test" {
  value = "SSH connection successful to ${var.target_host}"
}
