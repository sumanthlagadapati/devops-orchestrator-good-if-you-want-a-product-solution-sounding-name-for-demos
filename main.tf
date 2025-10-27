module "compute" {
  source = "./modules/compute"
  # ... existing inputs ...

  # PagerDuty forwarder configuration
  pagerduty_use_lambda       = var.pagerduty_use_lambda
  pagerduty_create_secret    = var.pagerduty_create_secret
  pagerduty_secret_arn       = var.pagerduty_secret_arn
  pagerduty_secret_name      = var.pagerduty_secret_name
}