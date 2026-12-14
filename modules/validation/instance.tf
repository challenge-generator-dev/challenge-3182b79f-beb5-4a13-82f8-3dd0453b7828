# Consulta la instancia objetivo sin crear ni modificar recursos en AWS.
data "aws_instance" "target" {
  # TODO(reto): implementa este bloque
  # TODO(reto): agregue aqui un bloque lifecycle con una postcondition que
}

locals {
  # TODO(reto): reemplace este valor provisional por el resultado booleano de
  # la validacion para que el modulo exponga si el estado observado cumple.
  validation_result = null
}