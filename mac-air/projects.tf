variable "additional_projects" {
  description = "Personal GitHub repositories to keep under ~/projects, supplied in the local terraform.tfvars.json."
  type        = set(string)
  default     = []

  validation {
    condition     = length(distinct([for name in var.additional_projects : lower(name)])) == length(var.additional_projects)
    error_message = "Repository paths must be unique on a case-insensitive filesystem."
  }

  validation {
    condition = alltrue([
      for name in var.additional_projects :
      can(regex("^[a-zA-Z0-9_-][a-zA-Z0-9_.-]*$", name)) &&
      !contains(["environments", "shell-history", "terraform-provider-host", "vault"], lower(name))
    ])
    error_message = "Use repository names only and omit the checkouts already managed in git.tf."
  }
}

resource "host_git_repo" "additional" {
  for_each = var.additional_projects

  url  = "git@github.com:dongho-jung/${each.key}.git"
  path = "${host_dir.projects.path}/${each.key}"

  delete_on_destroy = false

  depends_on = [host_ssh_config_host.github]
}
