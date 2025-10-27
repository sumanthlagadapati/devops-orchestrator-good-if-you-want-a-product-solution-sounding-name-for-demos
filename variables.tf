# PagerDuty forwarder vars
variable "pagerduty_use_lambda" {
  description = "Enable SNS -> Lambda PagerDuty forwarder"
  type        = bool
  default     = true
}

variable "pagerduty_create_secret" {
  description = "If true, Terraform creates a Secrets Manager secret for PagerDuty routing key (not recommended for prod)."
  type        = bool
  default     = false
}

variable "pagerduty_secret_arn" {
  description = "Existing Secrets Manager ARN containing PagerDuty routing key (JSON: {\"routing_key\":\"<KEY>\"})"
  type        = string
  default     = ""
}

variable "pagerduty_secret_name" {
  description = "If creating a new secret, name to use"
  type        = string
  default     = "pagerduty/pd-routing-key"
}