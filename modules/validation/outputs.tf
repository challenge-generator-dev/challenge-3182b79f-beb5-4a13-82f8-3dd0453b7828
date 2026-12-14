output "instance_id" {
  description = "Identificador de la instancia EC2 consultada por el módulo de validación."
  value       = data.aws_instance.target.id
}

output "observed_instance_state" {
  description = "Estado real de la instancia reportado por AWS al momento de ejecutar la validación."
  value       = data.aws_instance.target.instance_state
}

output "validation_result" {
  description = "Resultado de comparar el estado observado con el estado esperado. Se completa al implementar el ejercicio del módulo."
  value       = local.validation_result
}