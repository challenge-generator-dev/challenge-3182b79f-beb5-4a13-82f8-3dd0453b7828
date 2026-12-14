variable "service_name" {
  description = "Nombre del servicio utilizado como prefijo de los recursos de red."
  type        = string
  default     = "notification-service"

  validation {
    condition     = length(trimspace(var.service_name)) > 0
    error_message = "El nombre del servicio de red no puede estar vacío."
  }
}

variable "environment" {
  description = "Ambiente al que pertenece la red."
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "prod"], var.environment)
    error_message = "El ambiente de red debe ser dev o prod."
  }
}

variable "vpc_cidr" {
  description = "Bloque CIDR IPv4 que utilizará la VPC del módulo de red."
  type        = string

  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0))
    error_message = "El CIDR de la VPC debe tener un formato IPv4 válido."
  }
}

variable "public_subnet_cidr" {
  description = "Bloque CIDR exclusivo de la subred pública del módulo de red."
  type        = string

  validation {
    condition     = can(cidrhost(var.public_subnet_cidr, 0))
    error_message = "El CIDR de la subred pública debe ser válido."
  }
}

variable "private_subnet_cidr" {
  description = "Bloque CIDR exclusivo de la subred privada del módulo de red."
  type        = string

  validation {
    condition     = can(cidrhost(var.private_subnet_cidr, 0))
    error_message = "El CIDR de la subred privada debe ser válido."
  }
}

variable "availability_zone" {
  description = "Zona de disponibilidad en la que el módulo ubica ambas subredes."
  type        = string
  default     = "us-east-1a"

  validation {
    condition     = length(trimspace(var.availability_zone)) > 0
    error_message = "La zona de disponibilidad de red no puede estar vacía."
  }
}

variable "allowed_ssh_cidr" {
  description = "CIDR de administración autorizado para las reglas SSH del grupo de seguridad."
  type        = string

  validation {
    condition = (
      can(cidrhost(var.allowed_ssh_cidr, 0)) &&
      !contains(["0.0.0.0/0", "::/0"], var.allowed_ssh_cidr)
    )
    error_message = "El CIDR SSH debe ser válido y no puede representar acceso abierto a Internet."
  }
}

variable "application_port" {
  description = "Puerto TCP del servicio de notificaciones permitido por el grupo de seguridad."
  type        = number
  default     = 8080

  validation {
    condition     = var.application_port >= 1 && var.application_port <= 65535
    error_message = "El puerto de red de la aplicación debe estar entre 1 y 65535."
  }
}

variable "tags" {
  description = "Etiquetas adicionales que se combinan con las etiquetas comunes del módulo de red."
  type        = map(string)
  default     = {}
}