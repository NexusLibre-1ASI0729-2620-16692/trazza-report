## 4.6. Domain-Driven Software Architecture

En esta sección el equipo parte de lo alcanzado en el Big Picture Event Storming (sección 2.4) y lo profundiza desde la perspectiva de Domain-Driven Design, hasta identificar los Bounded Contexts, Aggregates, Commands, Queries y Domain Events de Trazza. Luego presenta la arquitectura de software de la solución aplicando el C4 Model en sus niveles de Context, Container y Component.

### 4.6.1. Design-Level Event Storming

El equipo realizó la sesión de Design-Level EventStorming en el tablero colaborativo de Figma (FigJam). Tomando como punto de partida los eventos del Big Picture, la sesión siguió estos pasos:

1. **Revisión del flujo principal:** se recorrió el camino completo desde la publicación de una ruta de retorno y de una solicitud de envío hasta la confirmación del pago del flete y la calificación mutua.
2. **Commands y actores:** para cada Domain Event se identificó el Command que lo provoca y el actor que lo ejecuta (Carrier, Merchant o el propio sistema).
3. **Aggregates:** se agruparon los Commands y Events alrededor del Aggregate que protege sus reglas de negocio (por ejemplo, `MatchProposal` solo puede aceptarse si sigue en estado `PENDING`).
4. **Policies:** se registraron las reacciones automáticas entre contextos, como "cuando se acepta una propuesta, se crea el viaje".
5. **Bounded Contexts:** se delimitaron cinco Bounded Contexts y se definió cómo se comunican entre sí mediante fachadas anticorrupción (Anti-Corruption Layer).

El Design-Level Event Storming parte del Big Picture Event Storming (sección 2.4) y lo profundiza desde la perspectiva de Domain-Driven Design, modelando cómo operará el negocio con la plataforma Trazza en funcionamiento (To-Be). Para cada fase (Onboarding, Emparejamiento, Ejecución y monitoreo, y Cierre), el equipo tradujo los puntos de dolor del As-Is en comandos, eventos, políticas, read models y sistemas externos, para luego agrupar comandos y eventos en agregados y delimitar los Bounded Contexts. La sesión se realizó en FigJam, con [completar: número] integrantes, durante [completar: duración], el [completar: fecha].

![Design-Level Event Storming 1](../assets/images/chapter4/domain-drive-architecture/design-level-event-storming-1.png)
<p align="center"><em>Figura 4.6.1.1. Fases de Onboarding y Emparejamiento. Fuente: elaboración propia.</em></p>
<br>

![Design-Level Event Storming 2](../assets/images/chapter4/domain-drive-architecture/design-level-event-storming-2.png)
<p align="center"><em>Figura 4.6.1.2. Fases de Ejecución y monitoreo, y Cierre. Fuente: elaboración propia.</em></p>
<br>

![Design-Level Event Storming 3](../assets/images/chapter4/domain-drive-architecture/design-level-event-storming-3.png)
<p align="center"><em>Figura 4.6.1.3. Bounded Contexts de Trazza. Fuente: elaboración propia.</em></p>

> *Fuente: Elaboración propia. Ver **Anexo B – Event Storming Completo** para el tablero interactivo completo en Figma.*

Como resultado se obtuvieron los siguientes Bounded Contexts, que corresponden a los módulos implementados en los Web Services (Java y Spring Boot) y en la Web Application (Angular):

| Bounded Context | Tipo de sub-dominio | Responsabilidad |
| :--- | :--- | :--- |
| IAM & Profiles | Soporte | Registro, inicio de sesión, verificación de identidad, perfiles de Carrier y Merchant, vehículos, conductores y direcciones guardadas. |
| Matchmaking & Routing | Core | Publicación de rutas de retorno y solicitudes de envío, sugerencias compatibles, propuestas de tarifa y chat de negociación. |
| Service Execution & Monitoring | Core | Ciclo de vida del viaje, seguimiento GPS, alertas de desvío, incidentes y dispositivos IoT. |
| Payment & Billing | Soporte | Planes, suscripciones de monitoreo, liquidación del flete y compensaciones por cancelación. |
| Loyalty & Reputation | Soporte | Calificaciones mutuas y puntos de lealtad. |

#### IAM & Profiles

| Elemento | Detalle |
| :--- | :--- |
| **Aggregates** | `User`, `CarrierProfile`, `MerchantProfile`, `Vehicle`, `Driver`, `SavedAddress`, `IdentityVerification`, `RefreshToken` |
| **Commands** | `SignUpCommand`, `SignInCommand`, `SignOutCommand`, `RefreshSessionCommand`, `AddRoleCommand`, `SubmitIdentityVerificationCommand`, `UpdateIdentityCommand`, `UpdateMerchantProfileCommand`, `CreateVehicleCommand`, `UpdateVehicleCommand`, `DeactivateVehicleCommand`, `CreateDriverCommand`, `UpdateDriverCommand`, `DeactivateDriverCommand`, `CreateSavedAddressCommand`, `DeleteSavedAddressCommand` |
| **Queries** | Obtener la cuenta del usuario, listar verificaciones de identidad, listar vehículos, conductores y direcciones guardadas |
| **Domain Events** | User Signed Up, User Signed In, Session Refreshed, Identity Verified, Vehicle Registered, Driver Registered, Address Saved |

#### Matchmaking & Routing

| Elemento | Detalle |
| :--- | :--- |
| **Aggregates** | `ReturnRoute`, `ShipmentRequest`, `MatchProposal`, `Message` |
| **Commands** | `CreateReturnRouteCommand`, `CancelReturnRouteCommand`, `CreateShipmentRequestCommand`, `CancelShipmentRequestCommand`, `CreateMatchProposalCommand`, `AcceptMatchProposalCommand`, `RejectMatchProposalCommand`, `CancelMatchProposalCommand`, `SendMessageCommand` |
| **Queries** | Listar mis rutas y envíos, sugerir envíos compatibles con una ruta, sugerir rutas para un envío, listar envíos abiertos, listar propuestas y mensajes |
| **Domain Events** | Return Route Published, Shipment Request Published, Shipment Request Cancelled, Rate Proposed, Proposal Accepted, Proposal Rejected, Message Sent |
| **Policies** | Cuando se acepta una propuesta, Service Execution & Monitoring crea el viaje y las demás propuestas del envío se cierran. |

#### Service Execution & Monitoring

| Elemento | Detalle |
| :--- | :--- |
| **Aggregates** | `Trip` (con las entidades `TripStatusChange`), `TrackingPoint`, `DeviationAlert`, `Incident` (con `IncidentEvidence`), `IotDevice` |
| **Commands** | `ConfirmTripCommand`, `AssignDriverCommand`, `PickUpTripCommand`, `RecordTrackingPointCommand`, `AcknowledgeDeviationAlertCommand`, `DeliverTripCommand`, `CancelTripCommand`, `ReportIncidentCommand`, `AddIncidentEvidenceCommand`, `ResolveIncidentCommand` |
| **Queries** | Listar mis viajes, obtener un viaje, historial de estados, puntos de seguimiento, alertas de desvío, incidentes y dispositivos IoT |
| **Domain Events** | Trip Scheduled, Cargo Picked Up, Tracking Point Recorded, Deviation Detected, Incident Reported, Incident Resolved, Trip Delivered, Trip Cancelled |
| **Policies** | Cuando el viaje se entrega, Payment & Billing crea la liquidación del flete; cuando se cancela, crea la compensación. Cuando el viaje se cierra, Loyalty & Reputation otorga puntos. |

#### Payment & Billing

| Elemento | Detalle |
| :--- | :--- |
| **Aggregates** | `Plan`, `Subscription` (con `SubscriptionVehicle`), `SubscriptionPayment`, `FreightSettlement`, `CancellationCompensation` |
| **Commands** | `SubscribeCommand`, `RenewSubscriptionCommand`, `CancelSubscriptionCommand`, `MarkFreightPaidCommand`, `ConfirmFreightReceivedCommand`, `UpdateCompensationCommand` |
| **Queries** | Listar planes, mis suscripciones, mis liquidaciones de flete y mis compensaciones |
| **Domain Events** | Subscription Created, Subscription Renewed, Subscription Cancelled, Freight Marked As Paid, Freight Receipt Confirmed, Compensation Updated |
| **Policies** | Cuando se suscribe un plan IoT, Service Execution & Monitoring presta los dispositivos a los vehículos; cuando se cancela, los recupera. |

#### Loyalty & Reputation

| Elemento | Detalle |
| :--- | :--- |
| **Aggregates** | `Rating`, `LoyaltyPointEntry` |
| **Commands** | `RateTripCommand`, `RedeemPointsCommand` |
| **Queries** | Calificaciones recibidas y dadas, resumen de reputación de un usuario y saldo de puntos de lealtad |
| **Domain Events** | Trip Rated, Loyalty Points Awarded, Loyalty Points Redeemed |

La comunicación entre Bounded Contexts no se hace accediendo a las tablas de otro contexto, sino a través de fachadas anticorrupción: `IamContextFacade`, `MatchmakingContextFacade`, `ExecutionContextFacade`, `BillingContextFacade` y `ReputationContextFacade`. De esta forma, cada contexto conserva su propio modelo y su lenguaje.

### 4.6.2. Software Architecture Context Diagram

A continuación se presenta el **Context Diagram** (Nivel 1), el cual ilustra de manera global la interacción de Trazza Platform con sus actores y sistemas externos.

![C4 Context Diagram](../assets/images/chapter4/domain-drive-architecture/SystemContext.png)

**Diagram key**
![C4 Context Diagram - Key](../assets/images/chapter4/domain-drive-architecture/SystemContext-key.png)

Los actores son el transportista y el emprendedor (MYPE). En la implementación actual, la verificación de identidad con RENIEC, el cobro de las suscripciones y la telemetría de los dispositivos IoT se simulan dentro de la propia plataforma. Además, Trazza no procesa el pago del flete: el emprendedor lo registra y el transportista confirma que lo recibió.

Los únicos sistemas externos son servicios abiertos del ecosistema OpenStreetMap: el **OpenStreetMap Tile Service** provee los mapas que la aplicación dibuja con Leaflet, **Nominatim** convierte direcciones en coordenadas (y viceversa) y **OSRM** calcula la ruta por calles entre los puntos de recojo y entrega.


### 4.6.3. Software Architecture Container Diagrams

Haciendo un acercamiento, el **Container diagram** (Nivel 2) detalla las aplicaciones principales que conforman el sistema y cómo se comunican entre sí.

![C4 Container Diagram](../assets/images/chapter4/domain-drive-architecture/Containers.png)

**Diagram key**
![C4 Container Diagram - Key](../assets/images/chapter4/domain-drive-architecture/Containers-key.png)

Los contenedores del sistema son los siguientes:

- **Landing Page:** sitio estático en HTML5, CSS3 y JavaScript, publicado en AWS Amplify Hosting.
- **Single-Page Application:** aplicación web en Angular 22 con TypeScript, Angular Material y Leaflet, publicada en AWS Amplify Hosting. Consume la API con JSON sobre HTTPS y JWT.
- **API Application:** RESTful Web Services en Java 21 con Spring Boot y Spring Data JPA, publicados en Amazon EC2 detrás de Amazon CloudFront y documentados con OpenAPI (Swagger UI).
- **Database:** MySQL 8 en Amazon RDS.

La Single-Page Application consume OpenStreetMap, Nominatim y OSRM directamente desde el navegador del usuario. La API Application no depende de estos servicios, ya que calcula las distancias entre coordenadas de forma local para el emparejamiento y la detección de desvíos.

### 4.6.4. Software Architecture Components Diagrams

A continuación se detalla la arquitectura interna de los dos contenedores principales de la plataforma Trazza, ilustrando cómo las responsabilidades se distribuyen a nivel de código fuente. En ambos contenedores hay un componente por bounded context (IAM & Profiles, Matchmaking & Routing, Service Execution & Monitoring, Payment & Billing y Loyalty & Reputation) y un Shared Kernel. En la API, los bounded contexts se comunican entre sí mediante fachadas de capa anticorrupción (ACL).

#### 4.6.4.1. Frontend Web Application Components

![C4 Component Diagram Frontend](../assets/images/chapter4/domain-drive-architecture/Components-SPA.png)

**Diagram key**
![C4 Component Diagram Frontend - Key](../assets/images/chapter4/domain-drive-architecture/Components-SPA-key.png)
#### 4.6.4.2. API Application Components

![C4 Component Diagram API](../assets/images/chapter4/domain-drive-architecture/Components-API.png)

**Diagram key**
![C4 Component Diagram API - Key](../assets/images/chapter4/domain-drive-architecture/Components-API-key.png)

