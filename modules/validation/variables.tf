variable "instance_id" {
  description = "Identificador de la instancia EC2 del servicio de notificaciones que será consultada y validada."
  type        = string

  validation {
    condition     = can(regex("^i-[0-9a-f]{8,17}$", var.instance_id))
    error_message = "El identificador de la instancia debe tener el formato de un ID de EC2, por ejemplo i-0123456789abcdef0."
  }
}

variable "expected_state" {
  description = "Estado esperado de la instancia objetivo después del aprovisionamiento. El módulo lo compara contra el estado observado en AWS."
  type        = string
  default     = "running"

  validation {
    condition = contains(
      ["pending", "running", "stopping", "stopped", "shutting-down", "terminated"],
      var.expected_state
    )
    error_message = "El estado esperado debe ser un estado válido del ciclo de vida de una instancia EC2."
  }
}