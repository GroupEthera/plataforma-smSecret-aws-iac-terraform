variable "name" {
  description = "Nombre del secreto en Secrets Manager."
  type        = string
}

variable "description" {
  description = "Descripcion del secreto."
  type        = string
  default     = ""
}

variable "kms_key_id" {
  description = "ID/ARN de la clave KMS para cifrar el secreto. null para la clave administrada por AWS."
  type        = string
  default     = null
}

variable "recovery_window_in_days" {
  description = "Dias de ventana de recuperacion antes de borrado definitivo (0 = borrado inmediato; 7-30 normal)."
  type        = number
  default     = 30

  validation {
    condition     = var.recovery_window_in_days == 0 || (var.recovery_window_in_days >= 7 && var.recovery_window_in_days <= 30)
    error_message = "recovery_window_in_days debe ser 0 (borrado inmediato) o estar entre 7 y 30."
  }
}

variable "secret_value" {
  description = "Valor inicial del secreto (string JSON o texto). null para no crear una version inicial (la cargara Plataforma)."
  type        = string
  default     = null
  sensitive   = true
}

variable "ignore_secret_value_changes" {
  description = "Si es true, Terraform fija el valor inicial pero ignora cambios posteriores (Plataforma rota el secreto sin terraform apply)."
  type        = bool
  default     = true
}

variable "create" {
  description = "Si es false, el modulo no crea ningun recurso."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Mapa de tags corporativos."
  type        = map(string)
  default     = {}
}
