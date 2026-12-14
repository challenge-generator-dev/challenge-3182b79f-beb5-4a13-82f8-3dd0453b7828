output "instance_id" {
  description = "Identificador asignado por AWS a la instancia de cómputo del servicio de notificaciones. Se utiliza para referenciar el recurso desde otros módulos y desde las salidas raíz."
  value       = aws_instance.this.id
}

output "private_ip" {
  description = "Dirección IPv4 privada asignada a la instancia dentro de la subred de aplicación. Permite la comunicación interna y sirve como referencia para las validaciones del ambiente."
  value       = aws_instance.this.private_ip
}

output "public_ip" {
  description = "Dirección IPv4 pública asignada a la instancia. Su valor puede ser una cadena vacía cuando el ambiente deshabilita la asignación automática de una IP pública."
  value       = aws_instance.this.public_ip
}