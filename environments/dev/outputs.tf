output "dev_vpc_id" {
    description = "ID de la VPC desplegada en dev"
    value       = module.networking.vpc_id
}

output "dev_public_subnets" {
    description = "IDs de las subredes públicas"
    value       = module.networking.public_subnet_ids
}

output "dev_private_subnets" {
    description = "IDs de las subredes privadas"
    value       = module.networking.private_subnet_ids
}