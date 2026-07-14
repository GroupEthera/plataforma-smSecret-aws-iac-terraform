# Modulo `plataforma-smSecret-aws-iac-terraform`

Secreto de AWS Secrets Manager con su version inicial opcional. Cubre el
secreto `db_credentials` del proyecto RTO.

Repositorio destino futuro: `plataforma-smSecret-aws-iac-terraform`.

> Modulo agregado durante la Fase 19 (extension de la Fase 18), por decision
> explicita del usuario: para que el caller sea 100% modulos sin recursos
> directos, SSM y Secrets necesitaban su propio modulo.

## Recursos que crea

- `aws_secretsmanager_secret`
- `aws_secretsmanager_secret_version` (solo si `secret_value != null`)

Con `ignore_secret_value_changes = true` (default), la version se crea con
`lifecycle { ignore_changes = [secret_string] }` — Plataforma rota el secreto
sin un `terraform apply` (replica el patron de `secrets.tf`).

## Validaciones

- `recovery_window_in_days` debe ser 0 o estar entre 7 y 30.

## Notas

`secret_value` esta marcado como `sensitive`. El modulo NO define `provider {}`
ni `backend {}` — eso es responsabilidad del caller (Fase 19).

## Requisitos

- Terraform >= 1.6
- Provider AWS >= 5.0.0, < 7.0.0 (la plantilla del banco fija ~> 5.0; este rango conserva
  la compatibilidad con el caller en 6.x - ver Fase 29, Paso 5.4 y GAP-04)

## Inputs and outputs

<!-- BEGIN_TF_DOCS -->
<!-- END_TF_DOCS -->