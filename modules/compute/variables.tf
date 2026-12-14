variable "service_name" {
  description = "Nombre lógico del servicio de notificaciones utilizado en los nombres y etiquetas del cómputo."
  type        = string
  default     = "notification-service"

  validation {
    condition     = length(trimspace(var.service_name)) > 0
    error_message = "El nombre del servicio de cómputo no puede estar vacío."
  }
}

variable "environment" {
  description = "Ambiente al que pertenece la instancia del servicio de notificaciones."
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "prod"], var.environment)
    error_message = "El ambiente de cómputo debe ser dev o prod."
  }
}

variable "ami_id" {
  description = "Identificador de la imagen de máquina Amazon utilizada para crear la instancia."
  type        = string
  default     = "ami-0c02fb55956c7d316"

  validation {
    condition     = can(regex("^ami-[0-9a-f]{8,17}$", var.ami_id))
    error_message = "La AMI de cómputo debe tener un identificador válido con formato ami- seguido de caracteres hexadecimales."
  }
}

variable "instance_type" {
  description = "Tipo de instancia EC2 que ejecutará el servicio de notificaciones."
  type        = string
  default     = "t3.micro"

  validation {
    condition     = length(trimspace(var.instance_type)) > 0
    error_message = "El tipo de instancia de cómputo no puede estar vacío."
  }
}

variable "key_name" {
  description = "Nombre del par de claves que se asociará a la instancia para administración controlada."
  type        = string
  default     = null

  validation {
    condition     = var.key_name == null ? true : length(trimspace(var.key_name)) > 0
    error_message = "El nombre del par de claves debe ser nulo o contener un valor no vacío."
  }
}

variable "subnet_id" {
  description = "Identificador de la subred en la que se ubicará la instancia del servicio."
  type        = string
  default     = null

  validation {
    condition     = var.subnet_id == null ? true : can(regex("^subnet-[0-9a-f]+$", var.subnet_id))
    error_message = "La subred de cómputo debe ser nula o tener un identificador AWS válido."
  }
}

variable "security_group_ids" {
  description = "Grupos de seguridad que se asociarán a la interfaz de red de la instancia."
  type        = list(string)
  default     = []

  validation {
    condition = alltrue([
      for security_group_id in var.security_group_ids :
      can(regex("^sg-[0-9a-f]+$", security_group_id))
    ])
    error_message = "Todos los grupos de seguridad de cómputo deben tener identificadores AWS válidos."
  }
}

variable "enable_public_ip" {
  description = "Indica si la instancia solicita una dirección IPv4 pública; la configuración segura esperada es false."
  type        = bool
  default     = false
}

variable "expected_instance_state" {
  description = "Estado de ciclo de vida que se utilizará para verificar el resultado del aprovisionamiento."
  type        = string
  default     = "running"

  validation {
    condition     = contains(["running", "stopped"], var.expected_instance_state)
    error_message = "El estado esperado de la instancia debe ser running o stopped."
  }
}

variable "tags" {
  description = "Etiquetas adicionales que se combinan con las etiquetas comunes de la instancia."
  type        = map(string)
  default     = {}
}