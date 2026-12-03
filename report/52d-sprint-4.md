### 5.2.4. Sprint 4

En esta sección se registra el Sprint 4, el Sprint de cierre de la versión (Release Review). Como las 48 User Stories del Product Backlog se implementaron en los Sprints 1 a 3, el Sprint 4 se organiza con ocho Technical Stories (TS01 a TS08) que cubren la calidad, la validación con usuarios, los videos, el despliegue final y el informe. Las evidencias de esta sección corresponden al cierre del Sprint, el 2026-12-02.

#### 5.2.4.1. Sprint Planning 4

| Sprint # | Sprint 4 |
| :--- | :--- |
| **Sprint Planning Background** | |
| Date | 2026-12-02 |
| Time | 11:00 PM |
| Location | Reunión virtual en Zoom |
| Prepared By | Peñaranda Caldas, Gabriel Augusto |
| Attendees (to planning meeting) | Checalla Apaza, Emanuel Renato / Lozano Quispe, Fabricio Jofred / Peñaranda Caldas, Gabriel Augusto / Pezo Castilla, Maria Jose / Vite Celis, Rodrigo Matias |
| Sprint 3 Review Summary | En el Sprint 3 se implementaron los Web Services con 74 operaciones REST documentadas con OpenAPI, se integró la Web Application v1.2.0 con ellos y se etiquetaron el release v1.0.0 y el hotfix v1.0.1 (2026-11-14). Quedan por confirmar las historias US26, US28 y US29 (To-Review), y los productos desplegados no responden en sus URLs. |
| Sprint 3 Retrospective Summary | El equipo valoró que cada bounded context se trabajara en su propia rama `feature/*` y que los Web Services quedaran documentados con OpenAPI. Como oportunidades de mejora identificó integrar la Web Application con la API antes del cierre del Sprint, agregar pruebas automatizadas desde el inicio y verificar las URLs desplegadas al terminar cada release. |
| **Sprint Goal & User Stories** | |
| Sprint 4 Goal | **Nuestro enfoque está en** entregar la versión final de Trazza: los tres productos desplegados y verificados, con pruebas automatizadas, validados con usuarios de ambos segmentos y documentados. **Creemos que esto entrega** confianza para adoptar la plataforma **a** los transportistas y comerciantes MYPE de Lima Metropolitana, y un producto mantenible al equipo y al docente. **Esto se confirmará cuando** (1) el Landing Page, la Web Application y los Web Services estén desplegados en su versión final, con releases etiquetados en SemVer y sus URLs verificadas; (2) `./mvnw test` de los Web Services y `npm test` de la Web Application pasen al 100 %, con al menos 90 pruebas unitarias en la Web Application (antes de este Sprint había 17); (3) se registren entre 3 y 5 entrevistas de validación por segmento (de 6 a 10 en total) y la evaluación heurística de Nielsen con la severidad de cada hallazgo; (4) los videos About-the-Product y About-the-Team estén publicados; y (5) las **8 historias técnicas (44 SP)** estén cerradas y el informe tenga sus seis capítulos completos. |
| Sprint 4 Velocity | 44 Story Points |
| Sum of Story Points | 44 Story Points (TS01: 8, TS02: 8, TS03: 5, TS04: 5, TS05: 5, TS06: 5, TS07: 5, TS08: 3) |

#### 5.2.4.2. Aspect Leaders and Collaborators

Los aspectos del Sprint 4 corresponden a las Technical Stories. La asignación se acordó en el Sprint Planning 4.

| Team Member (Last Name, First Name) | GitHub Username | Pruebas de los Web Services (L/C) | Pruebas de la Web Application (L/C) | Entrevistas y evaluación heurística (L/C) | Videos (L/C) | Despliegue final (L/C) | Informe final (L/C) |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| Checalla Apaza, Emanuel Renato | Emanuelca135 | C | C | C | C | C | C |
| Lozano Quispe, Fabricio Jofred | FabricioZz15 | C | C | L | C | C | C |
| Peñaranda Caldas, Gabriel Augusto | gapc2024 | L | C | C | C | L | C |
| Pezo Castilla, Maria Jose | MariaJosePezo | C | L | C | C | C | L |
| Vite Celis, Rodrigo Matias | rodriznnn | C | C | C | L | C | C |

#### 5.2.4.3. Sprint Backlog 4

El Sprint Backlog 4 contiene las ocho Technical Stories, definidas en la sección 3.3, y sus tareas. Al 2026-12-02, 20 tareas: 14 en **Done**, 2 en **In-Process**, 0 en **To-Review** y 4 en **To-do**.

| Id | Technical Story | Story Points |
| :--- | :--- | :---: |
| TS01 | Pruebas unitarias de los Web Services | 8 |
| TS02 | Pruebas de integración y aceptación de los Web Services | 8 |
| TS03 | Pruebas unitarias de la Web Application | 5 |
| TS04 | Entrevistas de validación | 5 |
| TS05 | Evaluación heurística y mejoras | 5 |
| TS06 | Videos About-the-Product y About-the-Team | 5 |
| TS07 | Despliegue final y release | 5 |
| TS08 | Informe final | 3 |

**URL público del Board:** [https://trello.com/b/Vup3HstZ/nexuslibretablero](https://trello.com/b/Vup3HstZ/nexuslibretablero)

**Product Backlog en Jira:** [https://trazza.atlassian.net/jira/software/projects/SCRUM/boards/1/backlog](https://trazza.atlassian.net/jira/software/projects/SCRUM/boards/1/backlog)

<div align="center">
  <img src="../assets/images/chapter5/trello/sprint-backlog-4.png" alt="Sprint Backlog 4 en Trello" width="800">
</div>

| Sprint # | Sprint 4 | | | | | | |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **User Story** | | **Work-Item / Task** | | | | | |
| **Id** | **Title** | **Id** | **Title** | **Description** | **Estimation (Hours)** | **Assigned To** | **Status (To-do / In-Process / To-Review / Done)** |
| TS01 | Pruebas unitarias de los Web Services | T01 | Pruebas unitarias de IAM, shared y Matchmaking | Escribir pruebas del dominio y de los servicios de aplicación de IAM, shared y Matchmaking. | 8 | Peñaranda Caldas, Gabriel Augusto | Done |
| TS01 | Pruebas unitarias de los Web Services | T02 | Pruebas unitarias de Execution | Escribir pruebas de los servicios de viaje, seguimiento GPS e incidencias. | 6 | Pezo Castilla, Maria Jose | Done |
| TS01 | Pruebas unitarias de los Web Services | T03 | Pruebas unitarias de Billing | Escribir pruebas de planes, suscripciones, liquidaciones y compensaciones. | 6 | Lozano Quispe, Fabricio Jofred | Done |
| TS01 | Pruebas unitarias de los Web Services | T04 | Pruebas unitarias de Reputation | Escribir pruebas de calificaciones y puntos de lealtad. | 6 | Vite Celis, Rodrigo Matias | To-do |
| TS02 | Pruebas de integración y aceptación de los Web Services | T05 | Pruebas de integración de los controladores REST | Probar los controladores contra una base de datos de prueba. | 8 | Checalla Apaza, Emanuel Renato | To-do |
| TS02 | Pruebas de integración y aceptación de los Web Services | T06 | Escenarios de aceptación en Gherkin | Redactar y automatizar los escenarios de aceptación de las historias principales. | 6 | Checalla Apaza, Emanuel Renato | To-do |
| TS03 | Pruebas unitarias de la Web Application | T07 | Pruebas unitarias de la Web Application: Execution | Agregar pruebas de las entidades, el store, el API, las rutas y las vistas de Execution, y su documentación. | 8 | Pezo Castilla, Maria Jose | Done |
| TS03 | Pruebas unitarias de la Web Application | T08 | Pruebas unitarias de la Web Application: otros contextos | Agregar pruebas de IAM, Matchmaking, Billing y Reputation. | 8 | Peñaranda Caldas, Gabriel Augusto | In-Process |
| TS04 | Entrevistas de validación | T09 | Guion y agenda de las entrevistas | Preparar las tareas, las preguntas y la agenda con 3 a 5 participantes por segmento. | 4 | Lozano Quispe, Fabricio Jofred | Done |
| TS04 | Entrevistas de validación | T10 | Realizar y grabar las entrevistas | Entrevistar a los participantes sobre el Landing Page y la aplicación y grabar cada sesión. | 8 | Lozano Quispe, Fabricio Jofred | Done |
| TS04 | Entrevistas de validación | T11 | Registro y resumen de las entrevistas | Completar la sección 5.3.2 con los datos, los videos y el resumen de cada entrevista. | 4 | Checalla Apaza, Emanuel Renato | Done |
| TS05 | Evaluación heurística y mejoras | T12 | Evaluación heurística | Aplicar las heurísticas con el formato del Anexo D y registrar los hallazgos con su severidad. | 6 | Lozano Quispe, Fabricio Jofred | Done |
| TS05 | Evaluación heurística y mejoras | T13 | Corrección de los hallazgos | Corregir los hallazgos de severidad 3 y 4 en el Landing Page y la Web Application. | 6 | Peñaranda Caldas, Gabriel Augusto | To-do |
| TS06 | Videos About-the-Product y About-the-Team | T14 | Video About-the-Product | Producir y publicar el video en Microsoft Stream y YouTube, e incrustarlo en el Landing Page. | 8 | Vite Celis, Rodrigo Matias | Done |
| TS06 | Videos About-the-Product y About-the-Team | T15 | Video About-the-Team | Producir y publicar el video del equipo en Microsoft Stream y YouTube. | 8 | Vite Celis, Rodrigo Matias | Done |
| TS07 | Despliegue final y release | T16 | Despliegue de los Web Services | Desplegar los Web Services con su base de datos MySQL y registrar la URL de la documentación. | 8 | Peñaranda Caldas, Gabriel Augusto | Done |
| TS07 | Despliegue final y release | T17 | Republicación del Landing Page y la Web Application | Volver a publicar el Landing Page y la Web Application y verificar sus URLs. | 4 | Peñaranda Caldas, Gabriel Augusto | Done |
| TS07 | Despliegue final y release | T18 | Releases y etiquetas | Crear los releases finales con Semantic Versioning y actualizar los CHANGELOG. | 3 | Peñaranda Caldas, Gabriel Augusto | Done |
| TS08 | Informe final | T19 | Reescritura del capítulo 5 | Reestructurar el capítulo 5 con los cuatro Sprints, la validación y el video. | 8 | Pezo Castilla, Maria Jose | Done |
| TS08 | Informe final | T20 | Revisión final del informe | Revisar los seis capítulos, el registro de versiones, los analíticos de colaboración y los anexos. | 6 | Pezo Castilla, Maria Jose | In-Process |

#### 5.2.4.4. Development Evidence for Sprint Review

Las tablas muestran los commits sin merge entre el 2026-11-16 y el 2026-11-26. Los commits de la reestructuración del capítulo 5 que se hagan después de este archivo se reflejarán en el release siguiente del informe.

**trazza-webapp**

| Repository | Branch | Commit Id | Commit Message | Commit Message Body | Committed on (Date) |
| :--- | :--- | :--- | :--- | :--- | :--- |
| NexusLibre-1ASI0729-2620-16692/trazza-webapp | feature/service-execution-monitoring | 1d7471d | test(execution): add trip status value object spec | - | 2026-11-26 |
| NexusLibre-1ASI0729-2620-16692/trazza-webapp | feature/service-execution-monitoring | 98bd03a | test(execution): add deviation alert entity spec | - | 2026-11-26 |
| NexusLibre-1ASI0729-2620-16692/trazza-webapp | feature/service-execution-monitoring | 982b7ec | test(execution): add incident entity spec | - | 2026-11-26 |
| NexusLibre-1ASI0729-2620-16692/trazza-webapp | feature/service-execution-monitoring | ee1898b | test(execution): add report incident command spec | - | 2026-11-26 |
| NexusLibre-1ASI0729-2620-16692/trazza-webapp | feature/service-execution-monitoring | bf58429 | test(execution): extend trip entity spec | - | 2026-11-26 |
| NexusLibre-1ASI0729-2620-16692/trazza-webapp | feature/service-execution-monitoring | 8c2cf29 | test(shared): add collections spec | - | 2026-11-26 |
| NexusLibre-1ASI0729-2620-16692/trazza-webapp | feature/service-execution-monitoring | efef248 | test(shared): add feedback service spec | - | 2026-11-26 |
| NexusLibre-1ASI0729-2620-16692/trazza-webapp | feature/service-execution-monitoring | 356c7ae | test(execution): add execution api spec | - | 2026-11-26 |
| NexusLibre-1ASI0729-2620-16692/trazza-webapp | feature/service-execution-monitoring | f74484e | test(execution): add execution store spec | - | 2026-11-26 |
| NexusLibre-1ASI0729-2620-16692/trazza-webapp | feature/service-execution-monitoring | 5f46949 | test(execution): add execution routes spec | - | 2026-11-26 |
| NexusLibre-1ASI0729-2620-16692/trazza-webapp | feature/service-execution-monitoring | 5c5d435 | test(execution): add trip list spec | - | 2026-11-26 |
| NexusLibre-1ASI0729-2620-16692/trazza-webapp | feature/service-execution-monitoring | ec5e155 | test(execution): add iot device list spec | - | 2026-11-26 |
| NexusLibre-1ASI0729-2620-16692/trazza-webapp | feature/service-execution-monitoring | a21e1f2 | test(execution): add incident panel spec | - | 2026-11-26 |
| NexusLibre-1ASI0729-2620-16692/trazza-webapp | feature/service-execution-monitoring | a3f5eeb | docs(execution): add bounded context documentation | - | 2026-11-26 |
| NexusLibre-1ASI0729-2620-16692/trazza-webapp | feature/service-execution-monitoring | 1e7ac96 | docs(execution): add tracking sequence diagram | - | 2026-11-26 |
| NexusLibre-1ASI0729-2620-16692/trazza-webapp | feature/service-execution-monitoring | a6910d1 | docs(adrs): add adr 014 trip tracking polling | - | 2026-11-26 |
| NexusLibre-1ASI0729-2620-16692/trazza-webapp | feature/service-execution-monitoring | c8db102 | docs(changelog): add unreleased execution tests and docs | - | 2026-11-26 |

**trazza-report**

| Repository | Branch | Commit Id | Commit Message | Commit Message Body | Committed on (Date) |
| :--- | :--- | :--- | :--- | :--- | :--- |
| NexusLibre-1ASI0729-2620-16692/trazza-report | feature/5-product-implementation-validation-deployment | 42291c2 | docs(chapter 5): update software configuration management | - | 2026-11-26 |
| NexusLibre-1ASI0729-2620-16692/trazza-report | feature/5-product-implementation-validation-deployment | 6818287 | docs(chapter 5): restructure landing page services and applications implementation | - | 2026-11-26 |
| NexusLibre-1ASI0729-2620-16692/trazza-report | feature/5-product-implementation-validation-deployment | fa95ca5 | docs(chapter 5): add sprint 1 | - | 2026-11-26 |
| NexusLibre-1ASI0729-2620-16692/trazza-report | feature/5-product-implementation-validation-deployment | bd15b1d | docs(chapter 5): add sprint 2 | - | 2026-11-26 |
| NexusLibre-1ASI0729-2620-16692/trazza-report | feature/5-product-implementation-validation-deployment | 44125cb | docs(chapter 5): add sprint 3 | - | 2026-11-26 |

**trazza-website**

Sin commits al 2026-11-26.

**trazza-webservice**

Sin commits al 2026-11-26.

#### 5.2.4.5. Execution Evidence for Sprint Review

Al 2026-11-26 se agregaron pruebas unitarias a la Web Application y documentación del bounded context Service Execution & Monitoring (`docs/execution-bounded-context.md`, `docs/execution-sequence.puml` y el ADR-014 en `docs/adrs.md`). `npm test` ejecuta **94 pruebas en 18 archivos** y todas pasan.

| Archivo de prueba | Pruebas |
| :--- | :---: |
| src/app/app.spec.ts | 1 |
| src/app/billing/domain/model/plan.entity.spec.ts | 2 |
| src/app/execution/application/execution.store.spec.ts | 10 |
| src/app/execution/domain/commands/report-incident.command.spec.ts | 4 |
| src/app/execution/domain/model/deviation-alert.entity.spec.ts | 3 |
| src/app/execution/domain/model/incident.entity.spec.ts | 4 |
| src/app/execution/domain/model/trip-status.value-object.spec.ts | 3 |
| src/app/execution/domain/model/trip.entity.spec.ts | 9 |
| src/app/execution/infrastructure/execution-api.spec.ts | 12 |
| src/app/execution/presentation/components/incident-panel/incident-panel.spec.ts | 5 |
| src/app/execution/presentation/execution.routes.spec.ts | 5 |
| src/app/execution/presentation/views/iot-device-list/iot-device-list.spec.ts | 4 |
| src/app/execution/presentation/views/trip-list/trip-list.spec.ts | 6 |
| src/app/iam/domain/model/value-objects.spec.ts | 3 |
| src/app/reputation/domain/model/reputation.spec.ts | 2 |
| src/app/shared/application/collections.spec.ts | 7 |
| src/app/shared/domain/model/money.value-object.spec.ts | 4 |
| src/app/shared/presentation/services/feedback.service.spec.ts | 10 |

Al 2026-12-02 se volvieron a ejecutar las pruebas sobre la rama `develop` de cada repositorio. En la Web Application (versión 1.3.1), `npm test` ejecuta **109 pruebas en 23 archivos** con Karma y Jasmine, y todas pasan. En los Web Services (versión 1.1.1), `./mvnw test` ejecuta **30 pruebas en 11 clases** con JUnit 5 y termina con `BUILD SUCCESS`; la prueba `contextLoads` levanta el contexto de Spring Boot contra la base de datos MySQL local.

<div align="center">
  <img src="../assets/images/chapter5/sprint4-webapp-tests.png" alt="Resultado de npm test de la Web Application en el Sprint 4" width="800">
  <p align="center"><em>Resultado de `npm test -- --watch=false` en trazza-webapp 1.3.1: 109 de 109 pruebas exitosas en Chrome. Se omite la tabla de archivos del build.</em></p>
  <br><br>
  <img src="../assets/images/chapter5/sprint4-webservice-tests.png" alt="Resultado de ./mvnw test de los Web Services en el Sprint 4" width="800">
  <p align="center"><em>Resultado de `./mvnw test` en trazza-webservice 1.1.1: 30 pruebas en 11 clases, sin fallos ni errores, y `BUILD SUCCESS`. Se omite el log de arranque de Spring Boot.</em></p>
</div>

**Video de navegación del Sprint 4:** [upc-pre-202620-1asi0729-16692-NexusLibre-productnavigation-sprint-4.mp4](https://upcedupe-my.sharepoint.com/:v:/g/personal/u202210836_upc_edu_pe/IQBQlBi51yLjRLQ9Yh_SyMtTATJDltv5aRoi4yyKS8PzS90?e=wuTrPM&nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJTdHJlYW1XZWJBcHAiLCJyZWZlcnJhbFZpZXciOiJTaGFyZURpYWxvZy1MaW5rIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXcifX0%3D)

#### 5.2.4.6. Services Documentation Evidence for Sprint Review

En el Sprint 4 el contrato de los Web Services no cambia: sigue documentado con las 74 operaciones descritas en la sección 5.2.3.6. La Technical Story TS02 agregará pruebas de integración de los controladores y escenarios de aceptación, cuyos resultados se registrarán aquí. La documentación desplegada está disponible en https://d3ffa60zhvxa6z.cloudfront.net/swagger-ui.html.

#### 5.2.4.7. Software Deployment Evidence for Sprint Review

La Technical Story TS07 reúne el despliegue final de los tres productos en la cuenta de AWS del equipo, en la región `us-east-1`. Al 2026-12-02, a las 11:34 p. m. (hora de Lima), los tres productos están publicados en su versión final y responden en sus URLs:

- **Base de datos:** la instancia de Amazon RDS for MySQL `trazza-mysql` (clase `db.t4g.micro`, zona `us-east-1f`) está disponible y solo acepta conexiones desde la API, sin acceso público.
- **Web Services:** la instancia de Amazon EC2 `trazza-api` (tipo `t3.small`, rol de IAM `trazza-api-ec2-role` e IMDSv2 obligatorio) ejecuta el `.jar` de Spring Boot. La API se publica por HTTPS mediante Amazon CloudFront; el endpoint `/api/v1/health` responde `healthy` con la base de datos conectada, y la documentación OpenAPI está disponible en Swagger UI.
- **Web Application:** la versión `v1.3.1` se publicó en AWS Amplify Hosting desde la rama `main` (implementación 4, del 2026-12-02 a las 2:55 p. m.).
- **Landing Page:** la versión `v1.1.0` se publicó en AWS Amplify Hosting desde la rama `main` (implementación 4, del 2026-12-02 a las 2:43 p. m.).

| Software Component | Deployment Platform | Repository / Branch | Version | URL publicada | Estado |
| :--- | :--- | :--- | :--- | :--- | :--- |
| Landing Page | AWS Amplify | Trazza-landingPage / main | `v1.1.0` | https://main.d2soatgf2kprn3.amplifyapp.com | Active |
| Frontend Web Application | AWS Amplify | Trazza-webApp / main | `v1.3.1` | https://main.d3ay7a8hqjpl0e.amplifyapp.com | Active |
| Web Services (RESTful API) | Amazon EC2 + Amazon CloudFront | webservice / main | `v1.1.1` | https://d3ffa60zhvxa6z.cloudfront.net/api/v1 | Active |
| Base de datos | Amazon RDS for MySQL | Script SQL del esquema | MySQL Community | Sin acceso público (solo desde la API) | Active |

<div align="center">
  <img src="../assets/images/chapter5/sprint4-deploy-ec2.png" alt="Instancia de Amazon EC2 trazza-api en ejecución" width="800">
  <p align="center"><em>Instancia de Amazon EC2 `trazza-api` en ejecución, con el rol `trazza-api-ec2-role` e IMDSv2 obligatorio.</em></p>
  <br><br>
  <img src="../assets/images/chapter5/sprint4-deploy-rds.png" alt="Instancia de Amazon RDS for MySQL trazza-mysql disponible" width="800">
  <p align="center"><em>Instancia de Amazon RDS for MySQL `trazza-mysql` disponible, sin puerta de enlace a Internet.</em></p>
  <br><br>
  <img src="../assets/images/chapter5/sprint4-deploy-amplify-landing.png" alt="Historial de implementaciones del Landing Page en AWS Amplify" width="800">
  <p align="center"><em>AWS Amplify, Landing Page: implementación 4 realizada desde la rama `main`.</em></p>
  <br><br>
  <img src="../assets/images/chapter5/sprint4-deploy-amplify-webapp.png" alt="Historial de implementaciones de la Web Application en AWS Amplify" width="800">
  <p align="center"><em>AWS Amplify, Web Application: implementación 4 realizada desde la rama `main`.</em></p>
</div>

#### 5.2.4.8. Team Collaboration Insights during Sprint

En el Sprint 4 el equipo trabajó en los cuatro repositorios siguiendo GitFlow: cada tarea se desarrolló en su rama `feature/*`, se integró a `develop` y se liberó a `main` con los releases `v1.3.0` y `v1.3.1` de la Web Application, `v1.1.0` y `v1.1.1` de los Web Services y las versiones 4.0 a 4.2 del informe. Cada integrante mantuvo el bounded context que tuvo a su cargo desde el Sprint 3 y lideró uno de los aspectos del Sprint.

La siguiente tabla cuenta los commits sin merge entre el 2026-11-16 y el 2026-12-02 en todas las ramas de cada repositorio. Los commits de Emanuel Checalla se registraron con las cuentas `Emanuelca135` y `Repato`, y los de Rodrigo Vite con la cuenta `xyzvitw`.

| Integrante | GitHub Username | trazza-report | trazza-website | trazza-webapp | trazza-webservice | Total |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| Checalla Apaza, Emanuel Renato | Emanuelca135 | 14 | 0 | 0 | 0 | 14 |
| Lozano Quispe, Fabricio Jofred | FabricioZz15 | 17 | 0 | 0 | 0 | 17 |
| Peñaranda Caldas, Gabriel Augusto | gapc2024 | 118 | 4 | 18 | 17 | 157 |
| Pezo Castilla, Maria Jose | MariaJosePezo | 114 | 12 | 44 | 0 | 170 |
| Vite Celis, Rodrigo Matias | rodriznnn | 27 | 0 | 0 | 0 | 27 |
| **Total** |  | **290** | **16** | **62** | **17** | **385** |

| Integrante | Bounded context a cargo | Aspecto que lideró en el Sprint 4 | Principal contribución en el Sprint 4 |
| :--- | :--- | :--- | :--- |
| Checalla Apaza, Emanuel Renato | IAM & Profiles (controladores REST de autenticación y gestión de flota) | Colaborador en todos los aspectos | Reescribió el Big Picture Event Storming (2.4) con sus imágenes, agregó el Design-Level Event Storming (4.6.1) y los enlaces a Figma del Needfinding. |
| Lozano Quispe, Fabricio Jofred | Payment & Billing (planes, suscripciones y liquidaciones) | Entrevistas y evaluación heurística | Actualizó los diagramas de clases (4.7) y de base de datos (4.8) según el código final, como diagramas como código en PlantUML y DBML, los agregó a los anexos y documentó los analíticos de colaboración del Sprint 2. |
| Peñaranda Caldas, Gabriel Augusto | IAM & Profiles, Service Matching & Routing y Shared Kernel | Pruebas de los Web Services y despliegue final | En los Web Services agregó el health check, las consultas de rutas, solicitudes y propuestas, los dispositivos IoT simulados, el simulador GPS y las pruebas de Matchmaking y del Shared Kernel (releases `v1.1.0` y `v1.1.1`). En la Web Application integró la búsqueda de direcciones con Nominatim, las rutas por calles con OSRM, el simulador GPS y los locales `en-US` / `es-419` (releases `v1.3.0` y `v1.3.1`). Desplegó los tres productos en AWS y en el informe regeneró los diagramas C4, incorporó Trello, el video About-the-Team y la generación del informe con Pandoc. |
| Pezo Castilla, Maria Jose | Service Execution & Monitoring (viajes, seguimiento e incidentes) | Pruebas de la Web Application e informe final | Escribió las pruebas unitarias del bounded context Execution en la Web Application, su documentación, el diagrama de secuencia del seguimiento y el ADR-014, y la guía de tema visual. En el Landing Page documentó la arquitectura y la localización, y en el informe reestructuró el capítulo 5 por Sprints y redactó el Sprint 4. |
| Vite Celis, Rodrigo Matias | Loyalty & Reputation (calificaciones y puntos de lealtad) | Videos | Registró las entrevistas de validación (5.3.2) con sus tablas, capturas, resúmenes y conclusiones, publicó el video About-the-Product (5.4) con su pauta de secuencias y testimonios, y actualizó los analíticos de colaboración de los Sprints 1 y 3. |

<div align="center">
  <img src="../assets/images/chapter5/sprint4-insights-report-contributors.jpg" alt="GitHub Insights, contribuidores de trazza-report durante el Sprint 4" width="800">
  <p align="center"><em>Contributors de trazza-report en `develop`: 227 commits sin merge. Maria Jose Pezo (96), Gabriel Peñaranda (85), Rodrigo Vite (24), Emanuel Checalla (13) y Fabricio Lozano (9).</em></p>
  <br><br>
  <img src="../assets/images/chapter5/sprint4-insights-report-network.jpg" alt="GitHub Insights, grafo de ramas de trazza-report durante el Sprint 4" width="800">
  <p align="center"><em>Network Graph de trazza-report: ramas `feature/report-corrections-and-cleanup`, `feature/validation-interviews-register` y `feature/about-the-product-testimonials`, integradas a `develop` y liberadas en `release/4.0`.</em></p>
  <br><br>
  <img src="../assets/images/chapter5/sprint4-insights-webapp-contributors.jpg" alt="GitHub Insights, contribuidores de trazza-webapp durante el Sprint 4" width="800">
  <p align="center"><em>Contributors de trazza-webapp en `develop` (últimos 3 meses): Gabriel Peñaranda (91 commits), Maria Jose Pezo (52), Fabricio Lozano (44), Rodrigo Vite (31) y Emanuel Checalla (19).</em></p>
  <br><br>
  <img src="../assets/images/chapter5/sprint4-insights-webapp-network.jpg" alt="GitHub Insights, grafo de ramas de trazza-webapp durante el Sprint 4" width="800">
  <p align="center"><em>Network Graph de trazza-webapp: ramas de documentación, localización regional, mapas y geocodificación, simulador GPS y changelog, con `release/1.3.0` y `hotfix/1.3.1` hacia `main`.</em></p>
  <br><br>
  <img src="../assets/images/chapter5/sprint4-insights-webservice-contributors.jpg" alt="GitHub Insights, contribuidores de trazza-webservice durante el Sprint 4" width="800">
  <p align="center"><em>Contributors de trazza-webservice en `main`: Gabriel Peñaranda (143 commits), Maria Jose Pezo (64), Fabricio Lozano (53), Rodrigo Vite (26), Petalia-Cosmetica (13) y Emanuel Checalla (1).</em></p>
  <br><br>
  <img src="../assets/images/chapter5/sprint4-insights-webservice-network.jpg" alt="GitHub Insights, grafo de ramas de trazza-webservice durante el Sprint 4" width="800">
  <p align="center"><em>Network Graph de trazza-webservice: ramas `feature/*` por funcionalidad (IAM, dispositivos IoT, salud de plataforma, consultas de matchmaking, localización y simulador GPS), con `hotfix/1.0.1`, `release/1.1.0` y `hotfix/1.1.1`.</em></p>
  <br><br>
  <img src="../assets/images/chapter5/sprint4-insights-website-contributors.jpg" alt="GitHub Insights, contribuidores de trazza-website durante el Sprint 4" width="800">
  <p align="center"><em>Contributors de trazza-website en `main`: Maria Jose Pezo (18 commits), Fabricio Lozano (16), Rodrigo Vite (16), Emanuel Checalla (8) y Gabriel Peñaranda (6).</em></p>
  <br><br>
  <img src="../assets/images/chapter5/sprint4-insights-website-network.jpg" alt="GitHub Insights, grafo de ramas de trazza-website durante el Sprint 4" width="800">
  <p align="center"><em>Network Graph de trazza-website: ramas de navegación del header, CTA hacia la web app, documentación y localización regional, liberadas en `release/1.1.0`.</em></p>
</div>
