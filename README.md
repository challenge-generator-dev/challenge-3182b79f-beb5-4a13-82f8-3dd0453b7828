# Aprovisionamiento de Infraestructura con Terraform

El objetivo de este reto es aprovisionar la infraestructura del servicio de notificaciones utilizando Terraform. El servicio de notificaciones es un componente clave en la arquitectura de la plataforma, responsable de enviar notificaciones a los usuarios a través de diferentes canales. La infraestructura debe incluir la red y el computo necesarios para el funcionamiento del servicio.

## Informacion General

| Campo | Valor |
|-------|-------|
| **Tema** | Infraestructura como codigo con Terraform |
| **Nivel** | advanced-l2 |
| **Tipo** | practical |
| **Tiempo estimado** | 8 horas |

## Stack

- **Lenguaje:** HCL
- **Framework:** Terraform con módulos y provider hashicorp/aws
- **Version:** Terraform >= 1.10, < 2.0; AWS provider ~> 5.0

## Fases del Reto

### Fase 0: Configuración del Proyecto

**Objetivo:** Tener el proyecto base del reto funcionando en tu máquina: clonar el repositorio, instalar las herramientas y ejecutar el comando de verificación antes de empezar a practicar.

**Tiempo estimado:** 15-30 minutos

**Instrucciones:**

- Instala las herramientas para ejecutar el proyecto: Terraform 1.5+.
- Clona el repositorio del reto (el enlace viene en la entrega del reto y en la sección "Repositorio del Proyecto" del PDF) y ábrelo en tu IDE.
- Instala las dependencias y ejecuta `terraform init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/network init -backend=false && terraform -chdir=modules/validation init -backend=false && terraform validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/network validate && terraform -chdir=modules/validation validate` en la raíz del repositorio.
- Si el comando falla, revisa el mensaje: puede deberse a bloques de práctica (`TODO(reto)`) todavía vacíos; el resto del repositorio no debería romperlo.
- Ubica los archivos de práctica: son los que contienen `TODO(reto)` (búscalos en el repositorio). Lee el README.md y el AGENTS.md antes de empezar.

**Entregable:** Ejecuta `terraform init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/network init -backend=false && terraform -chdir=modules/validation init -backend=false && terraform validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/network validate && terraform -chdir=modules/validation validate`; debe terminar sin errores. Si falla, revisa el mensaje antes de tocar código.

<details>
<summary>Pistas de conocimiento</summary>

- Los archivos con `TODO(reto)` son el ejercicio: el resto del repositorio ya está resuelto y no hace falta tocarlo.
- Si el comando de verificación falla, revisa la versión de las herramientas instaladas antes de modificar código.
- AGENTS.md describe el reto, el comando de verificación y las reglas del repositorio.

</details>

### Fase 1: Configuración Inicial

**Objetivo:** Configurar el entorno de Terraform y definir la estructura básica del proyecto.

**Tiempo estimado:** 2 horas

**Instrucciones:**

- Configura Terraform para trabajar con AWS.
- Define la estructura básica del proyecto de Terraform, incluyendo los archivos necesarios.

**Entregable:** Proyecto de Terraform configurado y estructurado.

<details>
<summary>Pistas de conocimiento</summary>

- Configuración de proveedores en Terraform.
- Estructura de directorios en proyectos de Terraform.

</details>

### Fase 2: Definición de la Infraestructura

**Objetivo:** Definir la red y el computo necesarios para el servicio de notificaciones.

**Tiempo estimado:** 3 horas

**Instrucciones:**

- Define la red virtual (VPC) y las subredes necesarias para el servicio.
- Define las instancias de computo (EC2) y los grupos de seguridad necesarios.

**Entregable:** Definición de la red y el computo en archivos de Terraform.

<details>
<summary>Pistas de conocimiento</summary>

- Creación de VPC y subredes en AWS.
- Configuración de instancias EC2 y grupos de seguridad.

</details>

### Fase 3: Aprovisionamiento y Validación

**Objetivo:** Aprovisionar la infraestructura definida y validar su correcto funcionamiento.

**Tiempo estimado:** 3 horas

**Instrucciones:**

- Conserva las piezas p1 a p4 como única definición de la infraestructura y utiliza p5 exclusivamente como lectura de verificación; no dupliques la VPC, la subred, el security group ni la instancia.
- Ejecuta terraform init, fmt -check, validate, plan y apply en el entorno efímero autorizado. Un plan exitoso o una simulación no sustituye la evidencia del aprovisionamiento solicitado.
- Después del apply, suministra el identificador real de la instancia a data.aws_instance.notifications y exige que su estado sea running mediante el postcondition.
- Comprueba también los casos de estado detenido, identificador inexistente e identificador vacío usando el proveedor simulado o inyección de fallos, sin necesidad de alterar la infraestructura real.
- Registra los resultados de la validación y destruye el entorno efímero con terraform destroy al finalizar para evitar costos residuales.

**Entregable:** Infraestructura de red y cómputo aplicada en un entorno AWS efímero autorizado, con evidencia de validación, comprobación posterior del estado running y limpieza controlada.

<details>
<summary>Pistas de conocimiento</summary>

- Comandos de Terraform para aprovisionar y destruir infraestructura.
- Métodos para validar el funcionamiento de la infraestructura.

</details>

## Dimensiones Evaluadas

- **queEs**: ¿Qué es Terraform y para qué se utiliza en este contexto?
- **paraQueSirve**: ¿Para qué sirve definir la infraestructura en archivos de Terraform?
- **comoSeUsa**: ¿Cómo se usa Terraform para aprovisionar la infraestructura?
- **erroresComunes**: ¿Cuáles son los errores comunes al definir y aprovisionar la infraestructura con Terraform?
- **queDecisionesImplica**: ¿Qué decisiones implica el aprovisionamiento de la infraestructura con Terraform?

## Criterios de Evaluacion

- Configuración inicial de Terraform.
- Definición de la red y el computo.
- Aprovisionamiento y validación de la infraestructura.

## Mapa de fases

La **Fase 0** es clonar el repositorio, instalar dependencias y correr las pruebas de aceptacion: todas fallan porque la logica de cada pieza esta pendiente.

| Fase | Pieza (skill) | Archivo:simbolo | Criterios | Prueba | Comando |
|------|---------------|-----------------|-----------|--------|---------|
| f1 — Configuración Inicial | Diseño de una red base parametrizada y validación temprana de entradas | — | La configuración declara la versión requerida de Terraform, las variables comunes y una estructura modular que puede inicializarse con backend local y validarse sin credenciales de AWS.; El módulo de red contiene una única definición de aws_vpc.notifications, con CIDR, DNS y etiquetas configurables por ambiente.; Un CIDR mal formado o un ambiente vacío produce un error de validación antes de planificar la creación de la VPC. | — | — |
| f2 — Definición de la Infraestructura | Segmentación de red y validación de pertenencia de CIDR | — | El plan compone una subred privada, un security group de mínimo privilegio y una instancia de cómputo sin dirección IP pública.; La instancia recibe por entradas de composición la subred y el security group, sin duplicar las declaraciones de red de otras piezas.; El cómputo exige IMDSv2, volumen raíz cifrado y las etiquetas comunes del servicio.; Las pruebas rechazan CIDR inválidos o fuera de la VPC, puertos fuera de rango, acceso administrativo abierto desde Internet, AMI inválida y solicitudes de IP pública. | — | — |
| f2 — Definición de la Infraestructura | Diseño de reglas de red con mínimo privilegio | — | El plan compone una subred privada, un security group de mínimo privilegio y una instancia de cómputo sin dirección IP pública.; La instancia recibe por entradas de composición la subred y el security group, sin duplicar las declaraciones de red de otras piezas.; El cómputo exige IMDSv2, volumen raíz cifrado y las etiquetas comunes del servicio.; Las pruebas rechazan CIDR inválidos o fuera de la VPC, puertos fuera de rango, acceso administrativo abierto desde Internet, AMI inválida y solicitudes de IP pública. | — | — |
| f2 — Definición de la Infraestructura | Aprovisionamiento de cómputo privado con endurecimiento básico | — | El plan compone una subred privada, un security group de mínimo privilegio y una instancia de cómputo sin dirección IP pública.; La instancia recibe por entradas de composición la subred y el security group, sin duplicar las declaraciones de red de otras piezas.; El cómputo exige IMDSv2, volumen raíz cifrado y las etiquetas comunes del servicio.; Las pruebas rechazan CIDR inválidos o fuera de la VPC, puertos fuera de rango, acceso administrativo abierto desde Internet, AMI inválida y solicitudes de IP pública. | — | — |
| f3 — Aprovisionamiento y Validación | Validación posterior al aprovisionamiento mediante lecturas y postcondiciones | — | En el entorno autorizado, terraform apply crea la red y el cómputo definidos en f1 y f2 y finaliza sin errores.; La lectura data.aws_instance.notifications confirma que la instancia aprovisionada existe y se encuentra en estado running; un estado detenido hace fallar la validación.; Un identificador inexistente propaga el error de AWS y un identificador vacío se rechaza antes de consultar al proveedor.; Se conservan las evidencias de aprovisionamiento y validación y la limpieza elimina los recursos efímeros. | — | — |

## Pruebas de aceptacion

Las pruebas de aceptacion (columna "Prueba" de la tabla) son de **solo lectura**: definen que significa "listo". No las edites, no las borres y no les agregues `skip`; lo que se resuelve es el codigo de cada pieza.

## Verificacion

Ejecuta este comando; debe terminar sin errores. Si falla, revisa el mensaje antes de tocar codigo:

```bash
terraform init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/network init -backend=false && terraform -chdir=modules/validation init -backend=false && terraform validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/network validate && terraform -chdir=modules/validation validate
```

---

*Reto generado automaticamente por Challenge Generator - Pragma*
