output "vpc_id" {
  description = "Identificador de la VPC del servicio de notificaciones."
  value       = module.network.vpc_id
}

output "public_subnet_id" {
  description = "Identificador de la subred pública de la VPC."
  value       = module.network.public_subnet_id
}

output "private_subnet_id" {
  description = "Identificador de la subred privada donde se ejecuta el servicio."
  value       = module.network.private_subnet_id
}

output "security_group_id" {
  description = "Identificador del grupo de seguridad asociado a la instancia."
  value       = module.network.security_group_id
}

output "instance_id" {
  description = "Identificador de la instancia EC2 del servicio de notificaciones."
  value       = module.compute.instance_id
}

output "instance_private_ip" {
  description = "Dirección IP privada asignada a la instancia EC2."
  value       = module.compute.private_ip
}

output "instance_public_ip" {
  description = "Dirección IP pública de la instancia; será null cuando el acceso público esté deshabilitado."
  value       = module.compute.public_ip
}

output "instance_state" {
  description = "Estado observado de la instancia durante la validación posterior al aprovisionamiento."
  value       = module.validation.observed_instance_state
}

output "validation_result" {
  description = "Resultado de comparar el estado observado con el estado esperado de la instancia."
  value       = module.validation.validation_result
}