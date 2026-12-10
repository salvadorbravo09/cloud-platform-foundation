variable "environment" {
  description = "Nombre del entorno (ej. dev, staging, prod)"
  type        = string
}

# Define el tamaño total de la red privada que se va a crear
variable "vpc_cidr" {
  description = "Bloque CIDR principal para la VPC"
  type        = string
  default     = "10.0.0.0/16"
}

# Son dos centros de datos fisicos distintos dentro de la region (us-east-1)
variable "azs" {
  description = "Lista de zonas de disponibilidad para la VPC"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}

variable "public_subnet_cidrs" {
  description = "CIDRs para subredes públicas (uno por AZ)"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "CIDRs para subredes privadas (uno por AZ)"
  type        = list(string)
  default     = ["10.0.10.0/24", "10.0.20.0/24"]
}