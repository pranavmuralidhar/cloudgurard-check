# CloudGuard static test only. Do not apply.
variable "logs_key_arn" {
  type = string
}

resource "aws_cloudwatch_log_group" "audit" {
  name              = "/cg-lab/audit"
  retention_in_days = 365
  kms_key_id        = var.logs_key_arn
}
