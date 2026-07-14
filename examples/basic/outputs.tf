output "secret_arn" {
  description = "ARN del secreto del ejemplo."
  value       = module.db_credentials.secret_arn
}
