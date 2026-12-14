# El perímetro de acceso de la aplicación pertenece a esta pieza.
# TODO(reto): crear aws_security_group.app dentro de la VPC y definir reglas
# para el puerto var.application_port y para SSH desde var.allowed_ssh_cidr.
# Mantener SSH, RDP y demás puertos administrativos cerrados a 0.0.0.0/0,
# aplicar local.application_security_group_tags y declarar la salida necesaria
# para el funcionamiento del servicio sin convertirla en una regla administrativa.