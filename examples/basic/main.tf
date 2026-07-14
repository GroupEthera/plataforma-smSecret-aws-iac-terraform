# Replica el secreto db_credentials del proyecto RTO (valor inicial fijado,
# rotacion posterior gestionada por Plataforma sin terraform apply).
module "db_credentials" {
  source = "../../"

  name        = "gbpp0278-rto-db-credentials-dev"
  description = "Credenciales de bases de datos Oracle (on-premise e OCI) y New Relic API Key"

  recovery_window_in_days = 7

  secret_value = jsonencode({
    onprem_db_user       = "audit_user"
    newrelic_license_key = "placeholder"
  })
  ignore_secret_value_changes = true

  tags = {
    Project = "GBPP0278"
  }
}
