locals {
  create_version         = var.create && var.secret_value != null
  create_version_tracked = local.create_version && !var.ignore_secret_value_changes
  create_version_ignored = local.create_version && var.ignore_secret_value_changes

  tags = merge(
    {
      "ManagedBy" = "Terraform"
      "Module"    = "plataforma-smSecret-aws-iac-terraform"
      "Secret"    = var.name
    },
    var.tags
  )
}
