output "secret_arn" {
  description = "ARN del secreto."
  value       = try(aws_secretsmanager_secret.this[0].arn, null)
}

output "secret_name" {
  description = "Nombre del secreto."
  value       = try(aws_secretsmanager_secret.this[0].name, null)
}

output "secret_id" {
  description = "ID del secreto."
  value       = try(aws_secretsmanager_secret.this[0].id, null)
}
