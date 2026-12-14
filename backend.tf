# Backend parcial: bucket, key y region se suministran por ambiente mediante
# terraform init -backend-config=environments/<ambiente>/backend.hcl.
# Cada ambiente utiliza una clave de estado independiente. Las credenciales
# provienen del entorno de ejecución y nunca se almacenan en el repositorio.
terraform {
  backend "s3" {
    encrypt      = true
    use_lockfile = true
  }
}