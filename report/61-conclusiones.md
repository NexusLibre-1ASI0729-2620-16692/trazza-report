# Conclusiones y Recomendaciones

## Conclusiones

En esta sección se contrastan el Problem Statement, los assumptions y las hipótesis del Lean UX Process (sección 1.2.2) con lo que el equipo obtuvo en las entrevistas de needfinding (sección 2.2), la evaluación heurística (sección 5.3.3) y los productos desplegados (sección 5.2).

**Sobre el Problem Statement.** Las entrevistas de needfinding confirmaron el problema planteado: el retorno sin carga fue el dolor central del 100 % de los transportistas entrevistados (entre el 45 % y el 90 % de sus viajes, o de 2 a 3 veces por semana), y el costo del transporte y el riesgo para la mercadería fueron el dolor del 100 % de los emprendedores. La brecha también se confirmó: ambos segmentos coordinan hoy por WhatsApp y llamadas, sin una herramienta que conecte la capacidad de retorno con la demanda.

**Sobre los assumptions.** El contraste con los segmentos dio los siguientes resultados:

* *Se confirmó* que ambos segmentos usan el celular como herramienta principal (100 % de los transportistas y 66,7 % de los emprendedores), por lo que la Web Application se diseñó con enfoque responsive y se probó en Mobile Web Browser (390 px).
* *Se confirmó* que la confianza es la condición de adopción: el 100 % de ambos segmentos pidió calificaciones, verificación del otro actor o seguimiento en tiempo real. Por eso se incorporaron la verificación de identidad con DNI, el registro con RUC, el Bounded Context Loyalty & Reputation y el monitoreo GPS.
* *Se ajustó* el assumption de negocio que proponía no cobrar nada: Trazza no cobra comisión por el flete, que se paga directamente entre las partes, pero se monetiza con planes de suscripción para transportistas (Rutas, IoT y Pack Flota).
* *Se ajustó* el assumption de un emparejamiento basado en IA: el producto empareja rutas de retorno y solicitudes de envío por compatibilidad de corredor, fecha y capacidad, y los entrevistados prefirieron conservar la negociación directa de la tarifa (100 % de los transportistas), por lo que la tarifa se acuerda en una propuesta entre las partes.

**Sobre las hipótesis.** El prototipo implementa el feature de cada hipótesis, pero las métricas de negocio (matches mensuales, DAU, CAC y retención) solo se pueden medir con la plataforma en operación real, por lo que quedan como criterios a medir después del lanzamiento:

| Hipótesis | Feature implementado | Evidencia obtenida | Estado |
| :--- | :--- | :--- | :--- |
| H1: +40 % de matches mensuales | Rutas de retorno, cargas sugeridas por corredor y propuestas | El 100 % de los transportistas esperaría de minutos a 45 minutos por una carga compatible. | Feature validado en needfinding; métrica por medir en operación. |
| H2: más de 500 DAU | Ubicación de direcciones en el mapa (Leaflet y OpenStreetMap) y direcciones guardadas | El 100 % de los emprendedores publicaría sus envíos y recibiría ofertas si la plataforma es confiable. | Feature implementado; métrica por medir en operación. |
| H3: CAC menor a $5 USD | Monitoreo GPS en vivo, alertas de desvío e historial de estados del viaje | El seguimiento en tiempo real fue condición de adopción para el 100 % de ambos segmentos. | Supuesto de valor confirmado; métrica por medir en operación. |
| H4: retención mayor al 60 % | Propuestas con chat de negociación y acuerdo aceptado por ambas partes | La negociación directa del precio fue el comportamiento del 100 % de los transportistas. | Supuesto de valor confirmado; métrica por medir en operación. |

**Sobre las validaciones.** La evaluación heurística identificó 12 problemas, ninguno de severidad 4. Los de prioridad alta (severidad 3) se toman como insumo para los siguientes Sprints, y los resultados de las entrevistas de validación con usuarios de ambos segmentos se registran en la sección 5.3.2.

**Sobre el proceso.** Scrum, como marco de trabajo ágil, junto con GitFlow, Conventional Commits y Semantic Versioning, permitió entregar en cada Sprint una nueva versión desplegada del Landing Page, de la Web Application (Angular) y de los Web Services (Java y Spring Boot), con el aporte de cada integrante registrado en GitHub.

## Recomendaciones

Para el roadmap de los productos digitales de Trazza se recomienda:

* **Lanzamiento controlado en Lima Este:** operar con un grupo inicial de transportistas y emprendedores para medir las métricas de las hipótesis (matches mensuales, DAU, CAC y retención) con datos reales.
* **Servicios reales en lugar de simulados:** integrar la verificación de identidad con RENIEC y SUNAT, una pasarela de pagos para las suscripciones y dispositivos GPS/IoT físicos en los vehículos.
* **Ayuda y onboarding:** agregar una guía inicial para usuarios con bajo nivel de digitalización, que la evaluación heurística identificó como pendiente.
* **Aplicación móvil:** dado que ambos segmentos son móviles primero, evaluar una aplicación móvil para el transportista que envíe la ubicación en segundo plano durante el viaje.
* **Expansión de rutas:** extender el emparejamiento a rutas interprovinciales manteniendo la separación por bounded contexts para escalar sin acoplamiento.

## Video About-the-Team

En esta sección se presenta el Video About-the-Team de NexusLibre, que muestra a los integrantes del equipo y el trabajo realizado durante el desarrollo de Trazza. El video abre con el equipo completo, que presenta a NexusLibre y el propósito de Trazza: conectar el espacio libre de los camiones en su viaje de retorno con los envíos de las micro y pequeñas empresas de Lima. Luego cada integrante cuenta qué lideró, cuál fue su mayor reto y qué aprendió, y el video cierra con un recorrido por la Web Application de Trazza mientras una voz en off resume el proceso que siguió el equipo, desde las entrevistas hasta el despliegue en AWS.

**Nombre del archivo:** `upc-pre-202620-1asi0729-16692-NexusLibre-about-the-team-sprint-4.mp4`

**URL del video en Microsoft Stream:** [Video About-the-Team de NexusLibre](https://upcedupe-my.sharepoint.com/:v:/g/personal/u202210836_upc_edu_pe/IQB1KCqu1e8hQ4U2nOva1DUjAYtE_-PotDFinOxgeyqsjts?e=uZheEK&nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJTdHJlYW1XZWJBcHAiLCJyZWZlcnJhbFZpZXciOiJTaGFyZURpYWxvZy1MaW5rIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXcifX0%3D)

**URL del video en YouTube:** [https://youtu.be/4PCD9YlNI2Q](https://youtu.be/4PCD9YlNI2Q)

**Duración:** 9 minutos con 8 segundos (00:09:08).

**Tiempos de inicio de cada parte**

| Inicio | Parte | Qué se presenta |
| :--- | :--- | :--- |
| 00:00:00 | Portada | Logo de Trazza, nombre de la startup NexusLibre y del curso. |
| 00:00:05 | Equipo completo | Los cinco integrantes presentan a NexusLibre, su propósito de transformar la logística con soluciones digitales y cómo nació Trazza. |
| 00:00:51 | Peñaranda Caldas, Gabriel Augusto | Team Leader. Lideró la arquitectura con el C4 Model, el Product Backlog y la coordinación de los Sprints 3 y 4; implementó el Bounded Context Matchmaking & Routing, el módulo shared y la documentación OpenAPI, y desplegó los productos en AWS. Su mayor reto fue integrar los módulos de todos con GitFlow y pull requests. |
| 00:02:51 | Pezo Castilla, Maria Jose | Lideró el Bounded Context Execution (viajes, seguimiento GPS, confirmación de recojo y entrega, alertas de desvío e IoT) con sus pruebas unitarias, sus vistas en la Web Application y la documentación del Landing Page. Estructuró el capítulo 5 del informe. Su mayor reto fue mantener el informe al día con el código. |
| 00:04:09 | Lozano Quispe, Fabricio Jofred | Lideró los flujos de diseño en Figma y desarrolló el Bounded Context Billing (planes, suscripciones, liquidación del flete y compensación por lucro cesante), vistas del flujo de matchmaking y el hero del Landing Page. Su mayor reto fue que la Web Application y los Web Services calzaran. |
| 00:05:07 | Vite Celis, Rodrigo Matias | Redactó el capítulo 3, desarrolló el Landing Page con su internacionalización, diseñó los user flows y mockups en Figma, e implementó el Bounded Context Reputation en los Web Services y la Web Application. Su mayor reto fue integrar su módulo con los demás. |
| 00:06:09 | El trabajo del equipo | Voz en off sobre el proceso del equipo. Hasta 00:07:49 se muestran los artefactos del informe de los que habla: Lean UX Canvas, User Task Matrix, User Personas, User Journey Map, Empathy Map, Event Storming, Bounded Contexts, Impact Map, Product Backlog en Jira, diseño del Landing Page y la Web Application, C4 Model, diagrama de clases, base de datos y el Landing Page implementado. Desde 00:07:49 se recorre la Web Application mientras la voz cubre el stack tecnológico (Angular y TypeScript, Java y Spring Boot, MySQL), GitFlow, la validación y el despliegue en AWS (EC2, Amplify, RDS y CloudFront). |
| 00:09:00 | Cierre | Foto del equipo con los nombres de los cinco integrantes. |

**Captura del video:**

![Captura del Video About-the-Team](../assets/images/chapter5/about-the-team-frame.png)
