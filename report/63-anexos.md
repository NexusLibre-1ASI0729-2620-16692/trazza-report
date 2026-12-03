# Anexos

## Anexo A. Videos de Exposiciones

A continuación, se listan progresivamente los enlaces a las exposiciones correspondientes a cada hito de evaluación del proyecto.

| Hito | Título del Video | Enlace Microsoft Stream |
| :--- | :--- | :--- |
| **AV1** | Exposición Sprint Review AV1 | https://tinyurl.com/mrxzz2yd |
| **TB1** | Exposición Sprint Review TB1 | [upc-pre-202620-1asi0729-16692-NexusLibre-keynote-tb1.mp4](https://upcedupe-my.sharepoint.com/:v:/g/personal/u202210836_upc_edu_pe/IQB4iIieEXLgTY0NDGDKdOCWAffPuq2jSt2JscaEYz-EMaQ?e=R1rXS0&nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJTdHJlYW1XZWJBcHAiLCJyZWZlcnJhbFZpZXciOiJTaGFyZURpYWxvZy1MaW5rIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXcifX0%3D) |
| **AV2** | Exposición Sprint Review AV2 | Pendiente |
| **TB2** | Exposición Release Review TB2 | Pendiente |
| **Sprint 1** | Video de navegación del Sprint 1 | [upc-pre-202620-1asi0729-16692-NexusLibre-productnavigation-sprint-1.mp4](https://upcedupe-my.sharepoint.com/:v:/g/personal/u202414356_upc_edu_pe/IQAHwNmBh-BrSIywebxTh1XRAXSQ67CxwXjsw4F17WnJ3nQ?e=dc5eL3&nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJTdHJlYW1XZWJBcHAiLCJyZWZlcnJhbFZpZXciOiJTaGFyZURpYWxvZy1MaW5rIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXcifX0%3D) |

<!-- Salto de Pagina -->
<div style="page-break-after: always;"></div>

## Anexo B. Event Storming Completo (Big Picture + Design Level)

Este anexo contiene el tablero completo de Event Storming realizado para el proyecto Trazza, que incluye tanto el **Big Picture Event Storming** (sección 2.4) como el **Design-Level Event Storming** (sección 4.6.1).

**Enlace al tablero interactivo en Figma:**  https://www.figma.com/board/WxMU6oKF4Vo3Z5UQ5XZrkm/Event-Storming?node-id=0-1&t=aqD0ryVwMf3WdoTD-1

> El tablero permite explorar de forma interactiva todos los eventos, comandos, actores, políticas, agregados y bounded contexts identificados durante los talleres.

<!-- Salto de Pagina -->
<div style="page-break-after: always;"></div>


## Anexo C. Diagrama de Base de Datos Completo (ERD)

Este anexo contiene el diagrama entidad-relación completo de la base de datos de Trazza, organizado según los Bounded Contexts definidos mediante Domain-Driven Design. Incluye el diagrama completo y un diagrama por cada Bounded Context, tal como se presentan en la sección 4.8. El código DBML de cada diagrama se encuentra en `assets/diagram-as-code/database-diagrams`.

**Fuente del diagrama (PlantUML):** [`assets/diagram-as-code/trazza-er-diagram.puml`](https://github.com/NexusLibre-1ASI0729-2620-16692/upc-pre-202620-1asi0729-16692-NexusLibre-report/blob/develop/assets/diagram-as-code/trazza-er-diagram.puml)

![Diagrama Entidad-Relación completo - Trazza](../assets/images/chapter4/database-design/trazza-er-diagram.png)

> El diagrama incluye las 29 tablas, con sus claves primarias, foráneas y restricciones de unicidad, de los Bounded Contexts IAM & Profiles, Matchmaking & Routing, Service Execution & Monitoring, Payment & Billing y Loyalty & Reputation.