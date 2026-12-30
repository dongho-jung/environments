# Terraform renders all of ~/.zshrc from its declared blocks, so a line that
# another tool appends there disappears on the next apply. Lines that must not
# reach this public repository, such as an AWS profile name, go in the ignored
# terraform.tfvars.json instead.
variable "local_zshrc_lines" {
  description = "Extra ~/.zshrc lines for this Mac only, supplied in the local terraform.tfvars.json."
  type        = list(string)
  default     = []
}

resource "host_file_block" "zshrc_local" {
  count = length(var.local_zshrc_lines) > 0 ? 1 : 0

  block   = host_file.zshrc.blocks.environment
  content = join("\n", var.local_zshrc_lines)
}
