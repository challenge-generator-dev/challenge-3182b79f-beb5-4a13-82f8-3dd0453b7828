# Configuración no sensible para el ambiente de desarrollo.
# Ejecutar desde la raíz con:
# terraform plan -var-file=environments/dev/terraform.tfvars

service_name   = "notification-service"
environment    = "dev"
instance_type  = "t3.micro"

# Segmentación de red y ubicación utilizadas en desarrollo.
vpc_cidr            = "10.20.0.0/16"
public_subnet_cidr  = "10.20.1.0/24"
private_subnet_cidr = "10.20.2.0/24"
availability_zone   = "us-east-1a"

# Administración restringida a la red privada del ambiente.
allowed_ssh_cidr = "10.20.0.0/16"
application_port = 8080

# La instancia permanece sin IP pública y se valida en estado operativo.
enable_public_ip        = false
expected_instance_state = "running"

tags = {
  Project     = "notification-service"
  Environment = "dev"
  ManagedBy   = "Terraform"
  Owner       = "platform-team"
  CostCenter  = "development"
}