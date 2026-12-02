# 4.8. Database Design

El diseño de base de datos de Trazza define la estructura utilizada para almacenar y relacionar la información generada por los principales procesos de la plataforma. La base de datos se organiza de acuerdo con los Bounded Contexts identificados mediante Domain-Driven Design (DDD), lo que permite mantener una separación lógica entre las responsabilidades de cada dominio.

Para la persistencia se utiliza MySQL, al que el Web Service accede con Spring Data JPA. El modelo se obtuvo de las entidades JPA del Web Service y comprende 29 tablas con sus claves primarias, claves foráneas y columnas obligatorias (marcadas como `not null` en los diagramas). Los identificadores públicos se guardan como `BINARY(16)`, las fechas en UTC como `DATETIME(6)`, las coordenadas como `POINT` y los estados como texto.

Las entidades del Web Service se refieren entre sí por identificador (por ejemplo `carrier_profile_id`) y no mediante relaciones JPA, de modo que las claves foráneas del modelo son referencias lógicas que el código mantiene al crear cada registro, incluso entre bounded contexts. Algunas reglas de unicidad (correo, placa, RUC, DNI, una propuesta por solicitud y ruta, una calificación por viaje y usuario) se validan en la capa de aplicación.

El diseño se divide en los siguientes Bounded Contexts: **IAM & Profiles**, **Matchmaking & Routing**, **Service Execution & Monitoring**, **Payment & Billing** y **Loyalty & Reputation**. El código de cada diagrama (DBML, para dbdiagram.io) se encuentra en `assets/diagram-as-code/database-diagrams`.

## 4.8.1. Entity-Relationship Diagram (ERD)

El diagrama completo integra las tablas de todos los Bounded Contexts y muestra las relaciones necesarias para soportar el flujo principal de la plataforma.

El flujo comienza con los usuarios y sus perfiles. Los transportistas registran vehículos y conductores y publican rutas de retorno, mientras que los emprendedores registran solicitudes de envío. Cada propuesta de un transportista sobre una solicitud, al ser aceptada, genera un viaje. Durante el viaje se registran el seguimiento, las desviaciones y las incidencias. Cuando el transportista entrega la carga se genera la liquidación del flete y, cuando el emprendedor confirma el viaje, ambos acumulan puntos de fidelidad y pueden calificarse.

A continuación se explica de forma sencilla cómo está organizada la base de datos en cada Bounded Context. En los diagramas por contexto, las tablas de otros contextos a las que se hace referencia aparecen resumidas, solo con su clave primaria y el nombre de su contexto.

**1. IAM & Profiles**

El Bounded Context **IAM & Profiles** almacena la información necesaria para identificar a los usuarios y administrar sus perfiles. La tabla `users` centraliza la cuenta (correo, hash de la contraseña, estado e intentos fallidos de acceso) y `user_roles` registra los roles que tiene cada cuenta (CARRIER o MERCHANT) con una clave primaria compuesta por `user_id` y `role`. Los datos personales se guardan en `person_identities`, que comparte la clave primaria con `users`; el DNI y el teléfono se almacenan cifrados y el DNI además como hash para validar que no se repita. Los intentos de verificación de identidad quedan en `identity_verifications` y las sesiones en `refresh_tokens`, donde solo se guarda el hash del token.

Según el rol, un usuario tiene un `carrier_profile` o un `merchant_profile` (este último con el RUC y el tipo de negocio). Del transportista dependen sus `vehicles` (placa, modelo, carga máxima y dimensiones de la caja) y sus `drivers`, mientras que `saved_addresses` guarda las direcciones frecuentes de cada usuario con su ubicación geográfica.

[![Diagrama Entidad-Relación - IAM & Profiles](../assets/images/chapter4/database-design/database-diagram-iam-profiles.png)](https://raw.githubusercontent.com/NexusLibre-1ASI0729-2620-16692/trazza-report/develop/assets/images/chapter4/database-design/database-diagram-iam-profiles.png)

[Ver diagrama ampliado](https://raw.githubusercontent.com/NexusLibre-1ASI0729-2620-16692/trazza-report/develop/assets/images/chapter4/database-design/database-diagram-iam-profiles.png)


**2. Matchmaking & Routing**

El Bounded Context **Matchmaking & Routing** almacena la publicación de rutas de retorno, las solicitudes de envío y la negociación entre transportistas y emprendedores. La tabla `return_routes` registra las rutas que publica un transportista, con el vehículo y el conductor asignados, el origen, el destino, la fecha de salida y la cantidad máxima de envíos. La tabla `shipment_requests` guarda las solicitudes de transporte de los emprendedores, con la carga (peso y volumen), los puntos de recojo y entrega, y la ventana horaria de recojo.

La relación entre una solicitud y una ruta se representa en `match_proposals`, donde se guarda la tarifa ofrecida y el estado de la propuesta. En `messages` se guardan los mensajes que intercambian el transportista y el emprendedor sobre cada propuesta.

[![Diagrama Entidad-Relación - Matchmaking & Routing](../assets/images/chapter4/database-design/database-diagram-matchmaking-routing.png)](https://raw.githubusercontent.com/NexusLibre-1ASI0729-2620-16692/trazza-report/develop/assets/images/chapter4/database-design/database-diagram-matchmaking-routing.png)

[Ver diagrama ampliado](https://raw.githubusercontent.com/NexusLibre-1ASI0729-2620-16692/trazza-report/develop/assets/images/chapter4/database-design/database-diagram-matchmaking-routing.png)


**3. Service Execution & Monitoring**

El Bounded Context **Service Execution & Monitoring** almacena la ejecución y el seguimiento de los servicios acordados. La tabla `trips` representa el viaje generado a partir de una propuesta aceptada: guarda la tarifa acordada, el estado, el conductor asignado y los momentos de recojo, entrega, confirmación o cancelación. Cada cambio de estado se registra en `trip_status_history`.

Durante el viaje, `tracking_points` guarda los puntos GPS, y `deviation_alerts` las desviaciones detectadas respecto a la ruta. Las incidencias se registran en `incidents` y las fotos que las respaldan en `incident_evidences`. La tabla `iot_devices` controla los sensores de carga que Trazza presta a los vehículos con plan de monitoreo IoT.

[![Diagrama Entidad-Relación - Service Execution & Monitoring](../assets/images/chapter4/database-design/database-diagram-service-execution-monitoring.png)](https://raw.githubusercontent.com/NexusLibre-1ASI0729-2620-16692/trazza-report/develop/assets/images/chapter4/database-design/database-diagram-service-execution-monitoring.png)

[Ver diagrama ampliado](https://raw.githubusercontent.com/NexusLibre-1ASI0729-2620-16692/trazza-report/develop/assets/images/chapter4/database-design/database-diagram-service-execution-monitoring.png)


**4. Payment & Billing**

El Bounded Context **Payment & Billing** almacena los planes, las suscripciones de los transportistas y la liquidación de los fletes. La tabla `plans` es el catálogo de planes (tipo de monitoreo, unidad de precio, precio y rango de vehículos). Cada `subscription` pertenece a un usuario y a un plan, y los vehículos que cubre se guardan en `subscription_vehicles`; sus cobros, simulados en el MVP, se registran en `subscription_payments`.

Por cada viaje, `freight_settlements` registra el monto del flete, cuándo el emprendedor lo marcó como pagado y cuándo el transportista confirmó la recepción; `cancellation_compensations` registra la compensación que se genera cuando el emprendedor cancela un viaje después de la hora de salida de la ruta. Ambas tablas usan el identificador del viaje como clave primaria, por lo que hay como máximo un registro de cada tipo por viaje.

[![Diagrama Entidad-Relación - Payment & Billing](../assets/images/chapter4/database-design/database-diagram-payment-billing.png)](https://raw.githubusercontent.com/NexusLibre-1ASI0729-2620-16692/trazza-report/develop/assets/images/chapter4/database-design/database-diagram-payment-billing.png)

[Ver diagrama ampliado](https://raw.githubusercontent.com/NexusLibre-1ASI0729-2620-16692/trazza-report/develop/assets/images/chapter4/database-design/database-diagram-payment-billing.png)


**5. Loyalty & Reputation**

El Bounded Context **Loyalty & Reputation** almacena la información con la que se construye la reputación de los usuarios. La tabla `ratings` registra las calificaciones hechas después de un viaje: el viaje, el usuario que califica, el usuario calificado, el puntaje y el comentario. Cada usuario puede calificar una sola vez a otro participante por viaje.

La tabla `loyalty_point_entries` registra los puntos de fidelidad de cada usuario, con su motivo (viaje completado, calificación realizada, canje o ajuste) y, cuando corresponde, el viaje asociado. El promedio de calificaciones, la cantidad de evaluaciones y el saldo de puntos se calculan a partir de estos registros, sin duplicarlos en tablas adicionales.

[![Diagrama Entidad-Relación - Loyalty & Reputation](../assets/images/chapter4/database-design/database-diagram-loyalty-reputation.png)](https://raw.githubusercontent.com/NexusLibre-1ASI0729-2620-16692/trazza-report/develop/assets/images/chapter4/database-design/database-diagram-loyalty-reputation.png)

[Ver diagrama ampliado](https://raw.githubusercontent.com/NexusLibre-1ASI0729-2620-16692/trazza-report/develop/assets/images/chapter4/database-design/database-diagram-loyalty-reputation.png)


**Complete Trazza Database Diagram**

Finalmente, el diagrama completo integra las 29 tablas de los cinco Bounded Contexts y permite ver cómo se relacionan: los viajes de Service Execution & Monitoring se apoyan en las propuestas de Matchmaking & Routing, y tanto la liquidación como las calificaciones y los puntos se asocian al viaje y a los usuarios de IAM & Profiles.

[![Diagrama Entidad-Relación - Trazza](../assets/images/chapter4/database-design/database-diagram-full.png)](https://raw.githubusercontent.com/NexusLibre-1ASI0729-2620-16692/trazza-report/develop/assets/images/chapter4/database-design/database-diagram-full.png)

[Ver diagrama ampliado](https://raw.githubusercontent.com/NexusLibre-1ASI0729-2620-16692/trazza-report/develop/assets/images/chapter4/database-design/database-diagram-full.png)

