variable "service_name" {
  description = "Nombre del servicio de notificaciones utilizado para nombrar y etiquetar los recursos."
  type        = string
  default     = "notification-service"

  validation {
    condition     = length(trimspace(var.service_name)) > 0
    error_message = "El nombre del servicio no puede estar vacío."
  }
}

variable "environment" {
  description = "Ambiente de despliegue. Los valores admitidos son dev y prod."
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "prod"], var.environment)
    error_message = "El ambiente debe ser dev o prod."
  }
}

variable "vpc_cidr" {
  description = "Bloque CIDR IPv4 asignado a la VPC del servicio."
  type        = string
  default     = "10.0.0.0/16"

  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0))
    error_message = "vpc_cidr debe ser un bloque CIDR válido."
  }
}

variable "public_subnet_cidr" {
  description = "Bloque CIDR de la subred pública, contenido dentro del CIDR de la VPC."
  type        = string
  default     = "10.0.1.0/24"

  validation {
    condition     = can(cidrhost(var.public_subnet_cidr, 0))
    error_message = "public_subnet_cidr debe ser un bloque CIDR válido."
  }
}

variable "private_subnet_cidr" {
  description = "Bloque CIDR de la subred privada destinada a los componentes internos del servicio."
  type        = string
  default     = "10.0.2.0/24"

  validation {
    condition     = can(cidrhost(var.private_subnet_cidr, 0))
    error_message = "private_subnet_cidr debe ser un bloque CIDR válido."
  }
}

variable "availability_zone" {
  description = "Zona de disponibilidad donde se crean las subredes del servicio."
  type        = string
  default     = "us-east-1a"

  validation {
    condition     = length(trimspace(var.availability_zone)) > 0
    error_message = "La zona de disponibilidad no puede estar vacía."
  }
}

variable "allowed_ssh_cidr" {
  description = "CIDR corporativo autorizado para administración SSH. No se admite exposición administrativa a Internet."
  type        = string
  default     = "10.0.0.0/8"

  validation {
    condition = (
      can(cidrhost(var.allowed_ssh_cidr, 0)) &&
      !contains(["0.0.0.0/0", "::/0"], var.allowed_ssh_cidr)
    )
    error_message = "allowed_ssh_cidr debe ser un CIDR válido y no puede abrir SSH a todo Internet."
  }
}

variable "application_port" {
  description = "Puerto TCP en el que el servicio de notificaciones recibe solicitudes."
  type        = number
  default     = 8080

  validation {
    condition     = var.application_port >= 1 && var.application_port <= 65535
    error_message = "El puerto de aplicación debe estar entre 1 y 65535."
  }
}

variable "instance_type" {
  description = "Tipo de instancia EC2 utilizado por el servicio de notificaciones."
  type        = string
  default     = "t3.micro"

  validation {
    condition     = length(trimspace(var.instance_type)) > 0
    error_message = "El tipo de instancia no puede estar vacío."
  }
}

variable "enable_public_ip" {
  description = "Indica si la instancia debe recibir una dirección IP pública. El valor seguro por defecto es false."
  type        = bool
  default     = false
}

variable "expected_instance_state" {
  description = "Estado esperado de la instancia después del aprovisionamiento para la validación posterior."
  type        = string
  default     = "running"

  validation {
    condition     = contains(["running", "stopped"], var.expected_instance_state)
    error_message = "El estado esperado debe ser running o stopped."
  }
}

variable "tags" {
  description = "Etiquetas adicionales que se combinan con las etiquetas comunes administradas por cada módulo."
  type        = map(string)
  default     = {}
}