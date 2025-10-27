output "vpc_id" {
  value = module.network.vpc_id
}

output "public_subnets" {
  value = module.network.public_subnets
}

output "private_subnets" {
  value = module.network.private_subnets
}

output "alb_dns" {
  value = module.compute.alb_dns_name
}

output "rds_endpoint" {
  value = module.compute.rds_endpoint
}

output "db_secret_arn" {
  value = module.compute.db_secret_arn
}