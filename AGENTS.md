# AGENTS.md

Instrucciones para el agente de IA que abra este repositorio (Claude Code, Cursor, Codex, Copilot, Gemini). Se cargan solas: no hay que pegar nada en ningun chat.

## Que es este repositorio

Es el codigo base de un reto de aprendizaje de Pragma: **Aprovisionamiento de Infraestructura con Terraform**.

| | |
|---|---|
| Tema | Infraestructura como codigo con Terraform |
| Nivel | advanced-l2 |
| Chapter | DevSecOps |
| Especialidad | DevSecOps |
| Stack | HCL / Terraform con módulos y provider hashicorp/aws |
| Patron arquitectonico | Composición desde una raíz de módulos network, compute y validation, parametrización por ambiente, backend S3 parcial con bloqueo de estado y validaciones nativas mediante precondition y postcondition. |
| Tiempo estimado | 8 horas |

## Receta del stack

Esqueleto obligatorio:

- `azure-pipelines.yml o .github/workflows/*.yml con stages reales`
- `Dockerfile multi-stage`
- `.dockerignore`
- `main.tf, variables.tf y outputs.tf de Terraform en la raiz del proyecto`
- `environments/{env}/terraform.tfvars`
- `scripts/ con los scripts de build y healthcheck`
- `sonar-project.properties`

Trampas conocidas:

- `required_version` de Terraform va como RANGO (`>= 1.5`), nunca exacto: pineado, el proyecto no corre con otra version instalada.
- Los providers tambien con restriccion flexible (`~> 5.0`).
- El Dockerfile multi-stage necesita que la etapa final copie el artefacto de la etapa de build, no el codigo fuente.

## Tu tarea

Dejar este proyecto en estado **verificable**: que el comando de verificacion corra sin errores. Escribi los archivos en disco, en este repositorio. No generes ZIPs ni archivos adjuntos.

En orden:

1. Corre `terraform init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/network init -backend=false && terraform -chdir=modules/validation init -backend=false && terraform validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/network validate && terraform -chdir=modules/validation validate` y mira que falla.
2. Completa lo que falte de la lista de abajo: manifiesto de dependencias, punto de entrada, capa de interfaz y las capas del patron declarado.
3. Arregla SOLO los errores que impiden compilar o arrancar.
4. Volve a correr `terraform init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/network init -backend=false && terraform -chdir=modules/validation init -backend=false && terraform validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/network validate && terraform -chdir=modules/validation validate` hasta que pase.
5. Pará ahí.

## Regla dura: las fases son trabajo del humano

**PROHIBIDO implementar los entregables de las fases.** El valor del reto esta en que la persona los resuelva. Tu trabajo es que tenga un proyecto que arranca; el hueco pedagogico se queda como esta.

No resuelvas nada de esto:

- **Fase 1 — Configuración Inicial**: Proyecto de Terraform configurado y estructurado.
- **Fase 2 — Definición de la Infraestructura**: Definición de la red y el computo en archivos de Terraform.
- **Fase 3 — Aprovisionamiento y Validación**: Infraestructura de red y cómputo aplicada en un entorno AWS efímero autorizado, con evidencia de validación, comprobación posterior del estado running y limpieza controlada.

Distincion operativa:

- **Arreglar** (si): import faltante, tipo que no existe, dependencia sin declarar, error de sintaxis, archivo referenciado que no existe.
- **No tocar** (no): logica de negocio incompleta, validaciones ausentes, secretos hardcodeados, APIs deprecadas que funcionan, concurrencia insegura, patrones mejorables. Eso es lo que la persona tiene que encontrar.

## Superficie de practica (NO completes)

Estos archivos SON el ejercicio de la persona. No los implementes; deja stubs. No toques la logica que el reto pide completar.

- [ ] `modules/network/vpc.tf` — La pieza p1 (Diseño de una red base parametrizada y validación temprana de entradas, fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/network/subnet.tf` — La pieza p2 (Segmentación de red y validación de pertenencia de CIDR, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/network/security_group.tf` — La pieza p3 (Diseño de reglas de red con mínimo privilegio, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/compute/instance.tf` — La pieza p4 (Aprovisionamiento de cómputo privado con endurecimiento básico, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/validation/instance.tf` — La pieza p5 (Validación posterior al aprovisionamiento mediante lecturas y postcondiciones, fase f3) vive aqui: este archivo es su unico dueno (blueprint v2).

## Mapa de fases

La **Fase 0** es clonar el repositorio, instalar dependencias y correr las pruebas de aceptacion: todas fallan porque la logica de cada pieza esta pendiente.

| Fase | Pieza (skill) | Archivo:simbolo | Criterios | Prueba | Comando |
|------|---------------|-----------------|-----------|--------|---------|
| f1 — Configuración Inicial | Diseño de una red base parametrizada y validación temprana de entradas | — | La configuración declara la versión requerida de Terraform, las variables comunes y una estructura modular que puede inicializarse con backend local y validarse sin credenciales de AWS.; El módulo de red contiene una única definición de aws_vpc.notifications, con CIDR, DNS y etiquetas configurables por ambiente.; Un CIDR mal formado o un ambiente vacío produce un error de validación antes de planificar la creación de la VPC. | — | — |
| f2 — Definición de la Infraestructura | Segmentación de red y validación de pertenencia de CIDR | — | El plan compone una subred privada, un security group de mínimo privilegio y una instancia de cómputo sin dirección IP pública.; La instancia recibe por entradas de composición la subred y el security group, sin duplicar las declaraciones de red de otras piezas.; El cómputo exige IMDSv2, volumen raíz cifrado y las etiquetas comunes del servicio.; Las pruebas rechazan CIDR inválidos o fuera de la VPC, puertos fuera de rango, acceso administrativo abierto desde Internet, AMI inválida y solicitudes de IP pública. | — | — |
| f2 — Definición de la Infraestructura | Diseño de reglas de red con mínimo privilegio | — | El plan compone una subred privada, un security group de mínimo privilegio y una instancia de cómputo sin dirección IP pública.; La instancia recibe por entradas de composición la subred y el security group, sin duplicar las declaraciones de red de otras piezas.; El cómputo exige IMDSv2, volumen raíz cifrado y las etiquetas comunes del servicio.; Las pruebas rechazan CIDR inválidos o fuera de la VPC, puertos fuera de rango, acceso administrativo abierto desde Internet, AMI inválida y solicitudes de IP pública. | — | — |
| f2 — Definición de la Infraestructura | Aprovisionamiento de cómputo privado con endurecimiento básico | — | El plan compone una subred privada, un security group de mínimo privilegio y una instancia de cómputo sin dirección IP pública.; La instancia recibe por entradas de composición la subred y el security group, sin duplicar las declaraciones de red de otras piezas.; El cómputo exige IMDSv2, volumen raíz cifrado y las etiquetas comunes del servicio.; Las pruebas rechazan CIDR inválidos o fuera de la VPC, puertos fuera de rango, acceso administrativo abierto desde Internet, AMI inválida y solicitudes de IP pública. | — | — |
| f3 — Aprovisionamiento y Validación | Validación posterior al aprovisionamiento mediante lecturas y postcondiciones | — | En el entorno autorizado, terraform apply crea la red y el cómputo definidos en f1 y f2 y finaliza sin errores.; La lectura data.aws_instance.notifications confirma que la instancia aprovisionada existe y se encuentra en estado running; un estado detenido hace fallar la validación.; Un identificador inexistente propaga el error de AWS y un identificador vacío se rechaza antes de consultar al proveedor.; Se conservan las evidencias de aprovisionamiento y validación y la limpieza elimina los recursos efímeros. | — | — |

## Pruebas de aceptacion y ubicacion de la logica

Las pruebas de aceptacion (columna "Prueba" de la tabla) son de **solo lectura**: definen que significa "listo". No las edites, no las borres y no les agregues `skip`; lo que se resuelve es el codigo de cada pieza.

La logica de cada pieza va en su archivo; no la muevas a otro.

## Lo que falta y tenes que completar

No se detectaron huecos: estan los archivos declarados, el boilerplate del stack y ninguna referencia quedo colgando. Igual corre el comando de verificacion — que los archivos existan no garantiza que compilen.

### Presentes (22)

- `versions.tf`
- `providers.tf`
- `variables.tf`
- `modules/network/variables.tf`
- `modules/network/locals.tf`
- `modules/network/vpc.tf`
- `modules/network/subnet.tf`
- `modules/network/security_group.tf`
- `modules/network/outputs.tf`
- `modules/compute/variables.tf`
- `modules/compute/locals.tf`
- `modules/compute/instance.tf`
- `modules/compute/outputs.tf`
- `modules/validation/variables.tf`
- `modules/validation/instance.tf`
- `modules/validation/outputs.tf`
- `.gitignore`
- `environments/dev/terraform.tfvars`
- `environments/prod/terraform.tfvars`
- `main.tf`
- `outputs.tf`
- `backend.tf`

### Capas del patron declarado

Son las capas que la propuesta arquitectonica plantea, marcadas segun existan hoy en el repo. Orientan donde poner el codigo nuevo; no son una condicion para compilar.

- `.` (ausente)
- `modules` (presente)
- `modules/network` (presente)
- `modules/compute` (presente)
- `modules/validation` (presente)
- `environments` (presente)
- `environments/dev` (presente)
- `environments/prod` (presente)

## Verificacion

```bash
terraform init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/network init -backend=false && terraform -chdir=modules/validation init -backend=false && terraform validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/network validate && terraform -chdir=modules/validation validate
```

El comando tiene que pasar SIN implementar los archivos de la superficie de practica: solo andamiaje.

Ese comando pasando es la definicion de "terminado" para vos.

## Convenciones que tenes que respetar

- Un solo ecosistema: no declares librerias de otro lenguaje ni mezcles gestores de paquetes.
- Toda libreria que uses tiene que estar declarada en el manifiesto de dependencias.
- Todo import declarado tiene que usarse; todo tipo usado tiene que existir o venir de una dependencia declarada.
- El patron es **Composición desde una raíz de módulos network, compute y validation, parametrización por ambiente, backend S3 parcial con bloqueo de estado y validaciones nativas mediante precondition y postcondition.**: los contratos (interfaces, puertos) los define la capa interna y los implementa la externa, nunca al revés.
- Los archivos que crees llevan implementacion real, no stubs: sin `TODO`, sin cuerpos vacios, sin `// getters y setters`.

## Contexto del candidato

Sirve para calibrar el nivel del codigo, no para resolver las fases.

- Perfil: Chapter DevOps, Especialidad Ingenieria, Tecnología Terraform, Advanced L2
- Brecha que el reto ataca: Aprovisionar infraestructura con Terraform (corrida e2e c1-1)
- Mision: Versionar la infraestructura del servicio de notificaciones

---

*Generado por Challenge Generator — Pragma. `README.md` tiene el enunciado completo del reto para la persona. `PROMPT_MEJORA.md` es la variante para pegar en un chat, si se prefiere ese flujo.*
