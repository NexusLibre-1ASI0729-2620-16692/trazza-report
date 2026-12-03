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

En esta sección se presenta el Video About-the-Team de Trazza, dirigido al docente y a los evaluadores del curso. El video presenta al equipo NexusLibre: quiénes son los cinco integrantes y qué bounded context lidera cada uno, cómo trabajaron durante los cuatro Sprints (herramientas, reuniones y flujo de ramas con GitFlow), qué aportó cada integrante al producto y qué aprendió, y cómo se comunicó el equipo según el Student Outcome 3 de ABET (comunicarse efectivamente con un rango de audiencias).

**Estado al 2026-12-02.** El video se encuentra en preparación; los datos marcados como pendientes se completan cuando se publique.

**Nombre del archivo:** `upc-pre-202620-1asi0729-16692-NexusLibre-about-the-team-sprint-4.mp4`

**URL del video en Microsoft Stream:** Pendiente

**URL del video en YouTube:** Pendiente

**Duración:** Pendiente

**Pauta de secuencias de contenido**

| Inicio | Sección | Quién presenta | Qué se presenta |
| :--- | :--- | :--- | :--- |
| Pendiente | Presentación del equipo | Gabriel Peñaranda | Los cinco integrantes y el bounded context que lidera cada uno. |
| Pendiente | Cómo trabajamos | Emanuel Checalla | Reuniones remotas, herramientas del equipo y cambios de flujo tras la retrospectiva del Sprint 2. |
| Pendiente | Recorrido y obstáculos | Rodrigo Vite y Fabricio Lozano | Los cuatro Sprints y los obstáculos que el equipo resolvió. |
| Pendiente | Aporte por integrante | Los cinco integrantes | Aporte al producto, aprendizaje y siguientes mejoras de cada bounded context. |
| Pendiente | Experiencia personal | Los cinco integrantes | Lo que cada integrante se lleva del curso y del equipo. |
| Pendiente | Comunicación efectiva (Student Outcome 3) | Rodrigo Vite y Maria Jose Pezo | Comunicación oral y escrita, y observaciones del equipo. |
| Pendiente | Cierre | Fabricio Lozano | Agradecimiento y cierre. |

**Cuadro representativo del video:** Pendiente
