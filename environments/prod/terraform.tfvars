# Configuración no sensible para el ambiente de producción.
# Ejecutar desde la raíz con:
# terraform plan -var-file=environments/prod/terraform.tfvars

service_name   = "notification-service"
environment    = "prod"
instance_type  = "t3.small"

# Rangos independientes para evitar solapamiento con desarrollo.
vpc_cidr            = "10.40.0.0/16"
public_subnet_cidr  = "10.40.1.0/24"
private_subnet_cidr = "10.40.2.0/24"
availability_zone   = "us-east-1b"

# Acceso administrativo limitado a la red privada de producción.
allowed_ssh_cidr = "10.40.0.0/16"
application_port = 8080

# La instancia no se expone directamente y debe quedar en ejecución.
enable_public_ip        = false
expected_instance_state = "running"

tags = {
  Project     = "notification-service"
  Environment = "prod"
  ManagedBy   = "Terraform"
  Owner       = "platform-team"
  CostCenter  = "production"
  Criticality = "high"
}