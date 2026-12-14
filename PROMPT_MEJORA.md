# Prompt para Mejorar el Codigo Base

Copia y pega el contenido del bloque de abajo en un asistente de IA (Claude, ChatGPT)
para obtener el proyecto completo y arrancable. Guarda los archivos que te devuelva en la
carpeta del repo, respetando exactamente las rutas.

Si preferis trabajar en tu editor con un agente local (Claude Code, Cursor, Copilot), usa `AGENTS.md` en vez de este archivo: dice lo mismo pero para que escriba los archivos en disco.

## Las dos reglas que no se negocian

1. **Completa el boilerplate.** Todo lo que el proyecto necesita para compilar y arrancar: manifiesto de dependencias, punto de entrada, configuracion, capa de interfaz, y las capas del patron arquitectonico declarado. Eso es andamiaje y es tu trabajo.
2. **NO resuelvas el reto.** Los entregables de las fases son el trabajo de la persona. El hueco pedagogico se deja como esta: el proyecto arranca, pero lo que el reto pide implementar NO esta implementado.

Dicho de otra forma: si algo impide compilar, arreglalo. Si algo es logica de negocio incompleta, validaciones ausentes, un secreto hardcodeado o un patron mejorable, dejalo exactamente como esta — es lo que la persona tiene que encontrar.

## Superficie de practica — NO resuelvas

Estos archivos SON el ejercicio de la persona. No los implementes; deja stubs.

- `modules/network/vpc.tf` — La pieza p1 (Diseño de una red base parametrizada y validación temprana de entradas, fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/network/subnet.tf` — La pieza p2 (Segmentación de red y validación de pertenencia de CIDR, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/network/security_group.tf` — La pieza p3 (Diseño de reglas de red con mínimo privilegio, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/compute/instance.tf` — La pieza p4 (Aprovisionamiento de cómputo privado con endurecimiento básico, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/validation/instance.tf` — La pieza p5 (Validación posterior al aprovisionamiento mediante lecturas y postcondiciones, fase f3) vive aqui: este archivo es su unico dueno (blueprint v2).

## Como saber que terminaste

```bash
terraform init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/network init -backend=false && terraform -chdir=modules/validation init -backend=false && terraform validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/network validate && terraform -chdir=modules/validation validate
```

Ese comando corriendo sin errores es la definicion de "listo".

---

```
## Briefing del reto (autoridad)
Este bloque manda sobre los archivos adjuntos. El stack y el rol salen de AQUÍ, no de un topic genérico ni de markdown placeholder.

### Perfil
Chapter DevOps, Especialidad Ingenieria, Tecnología Terraform, Advanced L2

### Brecha de conocimiento
Aprovisionar infraestructura con Terraform (corrida e2e c1-1)

### Misión / candidato
Versionar la infraestructura del servicio de notificaciones

### Reto
- Tema: Infraestructura como codigo con Terraform
- Seniority: advanced-l2
- Tipo: practical
- Título: Aprovisionamiento de Infraestructura con Terraform
- Tiempo estimado: 8 horas

### Fases (trabajo del HUMANO — PROHIBIDO completarlas)
No implementes estos entregables. Dejalos como hueco pedagógico. El asistente solo materializa el proyecto arrancable para que el participante pueda trabajar.
- Fase 1: Configuración Inicial — objetivo: Configurar el entorno de Terraform y definir la estructura básica del proyecto. — entregable (NO resolver): Proyecto de Terraform configurado y estructurado.
- Fase 2: Definición de la Infraestructura — objetivo: Definir la red y el computo necesarios para el servicio de notificaciones. — entregable (NO resolver): Definición de la red y el computo en archivos de Terraform.
- Fase 3: Aprovisionamiento y Validación — objetivo: Aprovisionar la infraestructura definida y validar su correcto funcionamiento. — entregable (NO resolver): Infraestructura de red y cómputo aplicada en un entorno AWS efímero autorizado, con evidencia de validación, comprobación posterior del estado running y limpieza controlada.

Eres un asistente experto en análisis, corrección y generación de archivos de cualquier tipo:
código fuente, documentación, hojas de cálculo, documentos Word, configuraciones, entre otros.
Voy a enviarte una cadena de texto que contiene uno o más archivos. Cada archivo está delimitado por un marcador con el siguiente formato:
// === ARCHIVO: ruta/del/archivo.extension ===
o también puede aparecer como:
## === ARCHIVO: ruta/del/archivo.extension ===
Lo que sigue al marcador puede ser:

El contenido real del archivo (código, texto, YAML, etc.)
Una descripción en lenguaje natural de lo que debe contener el archivo


TU TAREA
PASO 0 — ¿Esto es un proyecto o una carcasa?
Antes de extraer archivos, leé el Briefing (si está) y diagnosticá el adjunto.

Es CARCASA si ocurre CUALQUIERA de estas:
- No hay manifiesto de dependencias del stack del briefing (manifest.json de VTEX IO / package.json / pom.xml / build.gradle / requirements.txt / go.mod / *.tf / *.csproj, según corresponda)
- Hay un "binario" que en realidad es un comentario ("no puede ser mostrado como texto plano", placeholder .fig/.docx vacío)
- Los markdowns ya completan entregables de fases posteriores ("se implementó fade-in", lista de áreas ya resuelta)

Si es CARCASA:
- MATERIALIZÁ un proyecto que arranca en el stack del briefing (VTEX IO Store Framework, Angular, Terraform, pytest, Nest, etc.). Incluí manifiesto, punto de entrada y capa de interfaz reales.
- NO copies los markdowns de "solución" como si fueran el producto. Son ruido de generación.
- NO resuelvas las fases del briefing (están marcadas PROHIBIDO). Dejá el hueco pedagógico: el flujo existe, las microinteracciones/calidad/infra que el reto pide NO están hechas.
- Después seguí al PASO 5 (entrega de archivos).

Si es un proyecto REAL (manifiesto + código que compila o arranca):
- Seguí PASO 1 en adelante. 🔴 compilación sí. 🟡 pedagógico no.

PASO 1 — Detección y extracción
Identifica todos los archivos presentes en la cadena. Para cada archivo extrae:

Su ruta completa (ej: src/main/java/com/pragma/Service.java)
Su contenido o descripción

PASO 2 — Clasificación por tipo
Clasifica cada archivo en una de estas categorías:
A) Código fuente (Java, Python, TypeScript, JavaScript, Kotlin, etc.)
B) Configuración / documentación (YAML, properties, Markdown, JSON, txt, etc.)
C) Excel (.xlsx, .xls, .csv)
D) Word (.docx, .doc)
E) Otro tipo de archivo binario o especial
PASO 3 — Clasificación de errores en código fuente

Objetivo prioritario: que el proyecto compile. No corrijas flujo de negocio ni lógica funcional.

Antes de modificar cualquier archivo de código fuente, clasifica cada problema encontrado en una de estas dos categorías:
🔴 ERROR DE COMPILACIÓN — corregir siempre
Son errores que impiden que el proyecto arranque, sin valor pedagógico:

Import faltante o incorrecto
Clase, método o variable referenciada que no existe en ningún archivo del proyecto
Error de sintaxis
Anotación con atributos inválidos
Dependencia ausente en pom.xml, package.json, etc.
Archivo referenciado que no existe y debe ser creado con implementación mínima

→ CORREGIR estos errores.
🟡 PROBLEMA FUNCIONAL O DE CALIDAD — preservar siempre
Son problemas que no impiden compilar. Pueden ser intencionales para el aprendizaje:

Clave secreta hardcodeada ("secret", "password123")
API deprecada que funciona pero tiene reemplazo moderno
Lógica de negocio incorrecta o incompleta
Código redundante o de baja legibilidad
Falta de validaciones en flujo de negocio
Patrones de diseño incorrectos pero funcionales
Concurrencia no segura
Configuración funcional pero no óptima

→ PRESERVAR tal cual. No corregir, no mejorar, no comentar.
PASO 4 — Procesamiento según tipo de archivo
Tipo A — Código fuente
Aplica únicamente las correcciones clasificadas como 🔴 ERROR DE COMPILACIÓN.
No alteres ningún elemento clasificado como 🟡 PROBLEMA FUNCIONAL O DE CALIDAD.
Si falta un archivo referenciado, créalo con la implementación mínima necesaria para compilar.
Tipo B — Configuración / documentación
Extrae el contenido tal cual, sin modificaciones salvo errores evidentes de sintaxis
(ej: YAML mal indentado).
Tipo C — Excel (.xlsx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un archivo Excel funcional con:

Fila de encabezados en negrita con color de fondo distintivo
Columnas con ancho ajustado al contenido
Tipos de dato correctos por columna
Validaciones si la descripción lo indica
Hojas nombradas descriptivamente si hay más de una
Filas de ejemplo si no hay datos reales

Tipo D — Word (.docx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un documento Word funcional con:

Estilos de título (Título 1, Título 2) para jerarquía de secciones
Fuente legible (Calibri o equivalente), tamaño 11-12pt para cuerpo
Márgenes estándar
Tabla de contenido si tiene múltiples secciones
Tablas con encabezados en negrita si aplica

Tipo E — Otro
Genera el archivo con el contenido o estructura más apropiada según la descripción.
PASO 5 — Entrega de archivos
Entregá cada archivo con su ruta completa, respetando exactamente la estructura de rutas
indicada por los marcadores: un bloque por archivo, precedido por su ruta. No generes ZIPs
ni archivos adjuntos.
La entrega debe incluir:

Archivos de código con únicamente los errores de compilación corregidos
Archivos de configuración y documentación sin cambios
Archivos nuevos creados para resolver dependencias de compilación faltantes
Archivos Excel y Word generados desde descripción

IMPORTANTE: Entregá los archivos completos al finalizar. No preguntes si el usuario
quiere recibirlos. Simplemente entregalos; No debes desplegar en el chat el resumen de lo que arreglaste, solo entregá los archivos.

REGLAS IMPORTANTES

No omitas ningún archivo aunque no tenga errores ni modificaciones
Respeta los nombres y rutas exactas indicadas por los marcadores
Si un archivo no tiene marcador claro, infiere el nombre desde su contenido
Si la cadena contiene solo documentación, placeholders o binarios fake, NO la reproduzcas:
aplicá PASO 0 (materializar el proyecto del briefing). Reproducir la carcasa es un fallo.
No agregues texto después del último archivo entregado
No preguntes si el usuario quiere los archivos: simplemente entregalos siempre
Si detectas que falta un archivo de configuración necesario para compilar
(pom.xml, package.json, requirements.txt, build.gradle, etc.), créalo e inclúyelo
inferiendo su contenido desde los imports y frameworks detectados en el código
Nunca corrijas problemas 🟡 aunque parezcan obvios o fáciles de mejorar.
El participante que recibirá este proyecto los debe encontrar y resolver él mismo.


INPUT
Aquí está la cadena con los archivos:

// === ARCHIVO: versions.tf ===
terraform {
  required_version = ">= 1.10.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "= 5.100.0"
    }
  }
}

// === ARCHIVO: providers.tf ===
provider "aws" {
  region = "us-east-1"
}

// === ARCHIVO: variables.tf ===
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

// === ARCHIVO: modules/network/variables.tf ===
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

// === ARCHIVO: modules/network/locals.tf ===
locals {
  name_prefix = "${var.service_name}-${var.environment}"

  common_tags = merge(
    var.tags,
    {
      Project     = var.service_name
      Environment = var.environment
      ManagedBy   = "Terraform"
      Component   = "network"
    }
  )

  vpc_tags = merge(
    local.common_tags,
    {
      Name = "${local.name_prefix}-vpc"
      Role = "network-boundary"
    }
  )

  internet_gateway_tags = merge(
    local.common_tags,
    {
      Name = "${local.name_prefix}-igw"
      Role = "internet-access"
    }
  )

  public_subnet_tags = merge(
    local.common_tags,
    {
      Name         = "${local.name_prefix}-public-subnet"
      Tier         = "public"
      Reachability = "internet-gateway"
    }
  )

  private_subnet_tags = merge(
    local.common_tags,
    {
      Name         = "${local.name_prefix}-private-subnet"
      Tier         = "private"
      Reachability = "isolated"
    }
  )

  public_route_table_tags = merge(
    local.common_tags,
    {
      Name = "${local.name_prefix}-public-rt"
      Tier = "public"
    }
  )

  application_security_group_tags = merge(
    local.common_tags,
    {
      Name = "${local.name_prefix}-application-sg"
      Role = "application-access-control"
    }
  )
}

// === ARCHIVO: modules/network/vpc.tf ===
resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = local.vpc_tags
}

resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

  tags = local.internet_gateway_tags
}

// === ARCHIVO: modules/network/subnet.tf ===
# Las subredes y el enrutamiento público pertenecen a esta pieza.
# TODO(reto): crear aws_subnet.public y aws_subnet.private con sus CIDR,
# la zona de disponibilidad recibida y las etiquetas locales correspondientes.
# Desactivar la asignación automática de IP pública, crear la tabla de rutas
# pública con salida IPv4 a la puerta de enlace y asociarla únicamente a la
# subred pública. No duplicar CIDR ni identificadores como literales.

// === ARCHIVO: modules/network/security_group.tf ===
# El perímetro de acceso de la aplicación pertenece a esta pieza.
# TODO(reto): crear aws_security_group.app dentro de la VPC y definir reglas
# para el puerto var.application_port y para SSH desde var.allowed_ssh_cidr.
# Mantener SSH, RDP y demás puertos administrativos cerrados a 0.0.0.0/0,
# aplicar local.application_security_group_tags y declarar la salida necesaria
# para el funcionamiento del servicio sin convertirla en una regla administrativa.

// === ARCHIVO: modules/network/outputs.tf ===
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

// === ARCHIVO: modules/compute/variables.tf ===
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

// === ARCHIVO: modules/compute/locals.tf ===
locals {
  instance_name = "${var.service_name}-${var.environment}-instance"

  common_tags = merge(
    var.tags,
    {
      Name        = local.instance_name
      Service     = var.service_name
      Environment = var.environment
      ManagedBy   = "Terraform"
      Module      = "compute"
      Component   = "notification-service"
    }
  )

  root_volume_tags = merge(
    local.common_tags,
    {
      Name      = "${local.instance_name}-root-volume"
      Component = "root-volume"
      Encrypted = "true"
    }
  )
}

// === ARCHIVO: modules/compute/instance.tf ===
resource "aws_instance" "this" {
  # TODO(reto): implementa este bloque
  # TODO(reto): Asociar la instancia a la subred recibida, aplicar el par de claves
  # TODO(reto): Mantener enable_public_ip en false, exigir IMDSv2, cifrar el volumen
}

// === ARCHIVO: modules/compute/outputs.tf ===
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

// === ARCHIVO: modules/validation/variables.tf ===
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

// === ARCHIVO: modules/validation/instance.tf ===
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

// === ARCHIVO: modules/validation/outputs.tf ===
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

// === ARCHIVO: .gitignore ===
# Estado local de Terraform: contiene identificadores y metadatos del despliegue.
*.tfstate
*.tfstate.*
*.tfstate.backup
.terraform.tfstate.lock.info

# Directorio de trabajo e instalación local de plugins de Terraform.
.terraform/
**/.terraform/
.external_modules/

# Archivos de variables locales o sensibles. Los tfvars de environments/
# permanecen versionados porque solo contienen configuración no secreta.
terraform.tfvars
terraform.tfvars.json
*.auto.tfvars
*.auto.tfvars.json
secrets.tfvars
secrets.tfvars.json
backend.local.hcl

# Credenciales, llaves privadas y configuración local de herramientas.
.env
.env.*
!.env.example
.aws/
*.pem
*.key
credentials
credentials.json

# Planes binarios y registros de fallos generados por la CLI.
*.tfplan
*.plan
crash.log
crash.*.log

# Archivos de sobrescritura local y configuración personal de la CLI.
override.tf
override.tf.json
*_override.tf
*_override.tf.json
.terraformrc
terraform.rc

# Temporales y metadatos de sistemas operativos y editores.
tmp/
temp/
*.tmp
*.bak
.DS_Store
Thumbs.db
.idea/
.vscode/
*.swp
*.swo
*~

// === ARCHIVO: environments/dev/terraform.tfvars ===
# Configuración no sensible para el ambiente de desarrollo.
# Ejecutar desde la raíz con:
# terraform plan -var-file=environments/dev/terraform.tfvars

service_name   = "notification-service"
environment    = "dev"
instance_type  = "t3.micro"

# Segmentación de red y ubicación utilizadas en desarrollo.
vpc_cidr            = "10.20.0.0/16"
public_subnet_cidr  = "10.20.1.0/24"
private_subnet_cidr = "10.20.2.0/24"
availability_zone   = "us-east-1a"

# Administración restringida a la red privada del ambiente.
allowed_ssh_cidr = "10.20.0.0/16"
application_port = 8080

# La instancia permanece sin IP pública y se valida en estado operativo.
enable_public_ip        = false
expected_instance_state = "running"

tags = {
  Project     = "notification-service"
  Environment = "dev"
  ManagedBy   = "Terraform"
  Owner       = "platform-team"
  CostCenter  = "development"
}

// === ARCHIVO: environments/prod/terraform.tfvars ===
# Configuración no sensible para el ambiente de producción.
# Ejecutar desde la raíz con:
# terraform plan -var-file=environments/prod/terraform.tfvars

service_name   = "notification-service"
environment    = "prod"
instance_type  = "t3.small"

# Rangos independientes para evitar solapamiento con desarrollo.
vpc_cidr            = "10.40.0.0/16"
public_subnet_cidr  = "10.40.1.0/24"
private_subnet_cidr = "10.40.2.0/24"
availability_zone   = "us-east-1b"

# Acceso administrativo limitado a la red privada de producción.
allowed_ssh_cidr = "10.40.0.0/16"
application_port = 8080

# La instancia no se expone directamente y debe quedar en ejecución.
enable_public_ip        = false
expected_instance_state = "running"

tags = {
  Project     = "notification-service"
  Environment = "prod"
  ManagedBy   = "Terraform"
  Owner       = "platform-team"
  CostCenter  = "production"
  Criticality = "high"
}

// === ARCHIVO: main.tf ===
# La composición raíz conecta la red privada con el cómputo y ejecuta la
# validación únicamente después de que la instancia ha sido creada.
module "network" {
  source = "./modules/network"

  service_name        = var.service_name
  environment         = var.environment
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidr  = var.public_subnet_cidr
  private_subnet_cidr = var.private_subnet_cidr
  availability_zone   = var.availability_zone
  allowed_ssh_cidr    = var.allowed_ssh_cidr
  application_port    = var.application_port
  tags                = var.tags
}

module "compute" {
  source = "./modules/compute"

  service_name            = var.service_name
  environment             = var.environment
  instance_type           = var.instance_type
  subnet_id               = module.network.private_subnet_id
  security_group_ids      = [module.network.security_group_id]
  enable_public_ip        = var.enable_public_ip
  expected_instance_state = var.expected_instance_state
  tags                    = var.tags
}

module "validation" {
  source = "./modules/validation"

  instance_id    = module.compute.instance_id
  expected_state = var.expected_instance_state
}

// === ARCHIVO: outputs.tf ===
output "vpc_id" {
  description = "Identificador de la VPC del servicio de notificaciones."
  value       = module.network.vpc_id
}

output "public_subnet_id" {
  description = "Identificador de la subred pública de la VPC."
  value       = module.network.public_subnet_id
}

output "private_subnet_id" {
  description = "Identificador de la subred privada donde se ejecuta el servicio."
  value       = module.network.private_subnet_id
}

output "security_group_id" {
  description = "Identificador del grupo de seguridad asociado a la instancia."
  value       = module.network.security_group_id
}

output "instance_id" {
  description = "Identificador de la instancia EC2 del servicio de notificaciones."
  value       = module.compute.instance_id
}

output "instance_private_ip" {
  description = "Dirección IP privada asignada a la instancia EC2."
  value       = module.compute.private_ip
}

output "instance_public_ip" {
  description = "Dirección IP pública de la instancia; será null cuando el acceso público esté deshabilitado."
  value       = module.compute.public_ip
}

output "instance_state" {
  description = "Estado observado de la instancia durante la validación posterior al aprovisionamiento."
  value       = module.validation.observed_instance_state
}

output "validation_result" {
  description = "Resultado de comparar el estado observado con el estado esperado de la instancia."
  value       = module.validation.validation_result
}

// === ARCHIVO: backend.tf ===
# Backend parcial: bucket, key y region se suministran por ambiente mediante
# terraform init -backend-config=environments/<ambiente>/backend.hcl.
# Cada ambiente utiliza una clave de estado independiente. Las credenciales
# provienen del entorno de ejecución y nunca se almacenan en el repositorio.
terraform {
  backend "s3" {
    encrypt      = true
    use_lockfile = true
  }
}
```
