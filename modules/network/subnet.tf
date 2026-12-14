# Las subredes y el enrutamiento público pertenecen a esta pieza.
# TODO(reto): crear aws_subnet.public y aws_subnet.private con sus CIDR,
# la zona de disponibilidad recibida y las etiquetas locales correspondientes.
# Desactivar la asignación automática de IP pública, crear la tabla de rutas
# pública con salida IPv4 a la puerta de enlace y asociarla únicamente a la
# subred pública. No duplicar CIDR ni identificadores como literales.