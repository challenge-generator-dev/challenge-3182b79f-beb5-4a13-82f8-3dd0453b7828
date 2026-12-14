output "vpc_id" {
  description = "Identificador de la VPC del servicio de notificaciones, consumido por la composición raíz y por los recursos que requieren asociarse a la red."
  value       = aws_vpc.main.id
}

output "vpc_cidr_block" {
  description = "Bloque CIDR asignado a la VPC para documentar el rango de red y validar la segmentación entre las subredes pública y privada."
  value       = aws_vpc.main.cidr_block
}

output "public_subnet_id" {
  description = "Identificador de la subred pública destinado a los componentes de entrada que deban residir en ese segmento de red."
  value       = aws_subnet.public.id
}

output "private_subnet_id" {
  description = "Identificador de la subred privada que utiliza el módulo compute para ubicar la instancia sin exposición directa a Internet."
  value       = aws_subnet.private.id
}

output "security_group_id" {
  description = "Identificador del grupo de seguridad de la aplicación que el módulo compute debe asociar a la interfaz de red de la instancia."
  value       = aws_security_group.app.id
}

output "application_security_group_id" {
  description = "Salida explícita del grupo de seguridad aplicativo para mantener un contrato de red descriptivo entre los módulos y las salidas raíz."
  value       = aws_security_group.app.id
}