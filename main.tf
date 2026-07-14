resource "aws_secretsmanager_secret" "this" {
  count = var.create ? 1 : 0

  name                    = var.name
  description             = var.description
  kms_key_id              = var.kms_key_id
  recovery_window_in_days = var.recovery_window_in_days

  tags = local.tags
}

# Version cuyo valor Terraform sigue gestionando en cada apply.
resource "aws_secretsmanager_secret_version" "tracked" {
  count = local.create_version_tracked ? 1 : 0

  secret_id     = aws_secretsmanager_secret.this[0].id
  secret_string = var.secret_value
}

# Version cuyo valor Plataforma rota sin terraform apply: se fija el valor
# inicial pero se ignoran cambios posteriores (patron del secrets.tf real).
resource "aws_secretsmanager_secret_version" "ignored" {
  count = local.create_version_ignored ? 1 : 0

  secret_id     = aws_secretsmanager_secret.this[0].id
  secret_string = var.secret_value

  lifecycle {
    ignore_changes = [secret_string]
  }
}
