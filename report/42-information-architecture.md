## 4.2. Information Architecture.

En esta sección se definen las decisiones y fundamentos que orientan la organización del contenido dentro de las experiencias web de Trazza, tanto en el Landing Page como en la Web Application. El objetivo principal es facilitar la adaptación de los usuarios, como transportistas independientes y emprendedores MYPE, permitiéndoles acceder de manera rápida y sencilla a la información de sus rutas de retorno, envíos, ofertas, viajes en curso y liquidaciones. Para ello, se plantea una estructuración lógica basada en sistemas de organización, etiquetado, búsqueda y navegación, que optimizan la experiencia de uso y reducen el esfuerzo cognitivo.

### 4.2.1. Organization Systems.

Para la interfaz principal de Trazza, tanto en el dashboard web como en su versión móvil, se ha optado por un **sistema de organización** que prioriza el acceso rápido a la información crítica de la operación logística. Dado que la plataforma está orientada a la optimización de fletes de retorno y la reducción de pérdidas, se busca que transportistas y emprendedores puedan comprender de forma inmediata el estado general del sistema y tomar decisiones de emparejamiento con el menor esfuerzo posible.

Se adopta una **organización jerárquica**, ya que permite estructurar la información según su nivel de importancia e inmediatez. Este enfoque facilita que la capa superior muestre métricas clave (como rutas activas, ofertas pendientes, viajes del mes, envíos en tránsito y calificación promedio), mientras que los niveles inferiores agrupan información detallada como las rutas publicadas, las cargas compatibles o el historial de liquidaciones. Complementariamente, se emplea una **organización secuencial** en procesos críticos que requieren una guía paso a paso, como la publicación de capacidad ociosa, la publicación de un *shipment* o el wireflow de 8 estados del *carrier*.

En cuanto a la categorización del contenido, el sistema agrupa la información en función de objetos de negocio y criterios específicos mediante las siguientes modalidades:

| Criterio de Organización | Aplicación en Trazza |
| :--- | :--- |
| **Jerárquica (Visual hierarchy)** | Métricas clave e indicadores de rendimiento ubicados en la capa superior del Dashboard por encima del detalle operativo. |
| **Secuencial (Step-by-step)** | Wireflow de publicación de retorno, publicación de envío (*Shipment*) y confirmación de match. |
| **Matricial** | Tabla comparativa de soluciones en el Landing Page cruzando dimensiones frente a la competencia. |
| **Cronológica** | Historial de viajes cerrados, próximo viaje de retorno en el Dashboard y seguimiento en tiempo real del trayecto sobre el mapa. |
| **Por audiencia (Rol)** | Menús diferenciados para Carrier y Merchant según el rol activo de la cuenta. |

### 4.2.2. Labeling Systems.

Esta sección se centra en la forma en que se nombran los grupos de información dentro de Trazza. El objetivo es que las **etiquetas** sean precisas, consistentes y alineadas al tono de comunicación serio, respetuoso y directo definido en el Style Guide (sección 4.1). En un contexto logístico, es fundamental que el usuario comprenda de inmediato el significado de cada sección para evitar errores en las operaciones de carga.

Se han priorizado etiquetas claras y estandarizadas en español, reservando en inglés únicamente los términos del *Ubiquitous Language* del dominio (`Carrier`, `Merchant`, `Shipment`, `Match`) cuando se referencian internamente en el diseño técnico. A continuación se detallan las etiquetas principales:

#### Landing Page
El idioma por defecto es inglés y el selector EN | ES cambia la página a español.

| Etiqueta (EN / ES) | Descripción / Asociación en la mente del visitante |
| :--- | :--- |
| **How it works / Cómo funciona** | Explicación del flujo de 3 pasos (publicación, sugerencia de cargas compatibles, negociación y seguimiento). |
| **For Carriers / Para transportistas** | Beneficios para el transportista: ingreso extra en el viaje de retorno sin comisión por flete. |
| **For Merchants / Para comerciantes** | Beneficios para el emprendedor: envíos con transportistas verificados y seguimiento en vivo. |
| **Plans / Planes** | Planes para transportistas (Free y Pro), sin comisión por viaje. |
| **Testimonials / Testimonios** | Validación social con casos de *carriers* y *merchants*. |
| **Contact / Contacto** | Vía de comunicación directa con el equipo Trazza. |
| **Sign in / Iniciar sesión** | Acceso a la Web Application. |
| **I'm a Carrier / I'm a Merchant** | Par de CTAs que segmentan al visitante y lo llevan al registro con el rol correspondiente en la Web Application. |
| **Terms & Conditions / Privacy Policy / Complaints Book** | Enlaces del footer a los Términos y Condiciones, la Política de Privacidad y el Libro de Reclamaciones. |

#### Web Application (Sidebar)
Las etiquetas se muestran en inglés por defecto (`en`) y en español (`es`) con el selector de idioma. El menú lateral cambia según el rol de la cuenta.

| Etiqueta (EN / ES) | Rol | Asociación en la mente del usuario |
| :--- | :--- | :--- |
| **Dashboard / Inicio** | Ambos | Vista general con indicadores y accesos a la operación activa. |
| **My Return Routes / Mis rutas de retorno** | Carrier | Publicación y gestión de rutas de retorno con capacidad libre. |
| **Load Suggestions / Cargas sugeridas** | Carrier | Solicitudes de envío abiertas que son compatibles con sus rutas. |
| **Freight Requests / Solicitudes de envío** | Merchant | Publicación y gestión de solicitudes de envío. |
| **Find Carriers / Buscar transportistas** | Merchant | Rutas de retorno compatibles con una solicitud de envío. |
| **Offers / Ofertas** | Ambos | Propuestas de tarifa, negociación y chat entre las partes. |
| **Active Trip / Viaje activo** | Carrier | Viaje en curso, envío de ubicación, alertas de desvío e incidencias. |
| **Trip History / Historial de viajes** | Carrier | Viajes cerrados del transportista. |
| **Shipment Tracking / Seguimiento de envíos** | Merchant | Seguimiento en el mapa de los envíos en curso. |
| **Shipment History / Historial de envíos** | Merchant | Envíos cerrados del emprendedor. |
| **My Vehicles / Mis vehículos** | Carrier | Registro de la flota (placa y capacidad). |
| **Ratings / Calificaciones** | Ambos | Calificaciones recibidas y otorgadas después de cada viaje. |
| **Points / Puntos** | Ambos | Saldo y movimientos de puntos de fidelidad. |
| **Plans / Planes** | Carrier | Catálogo de planes de suscripción. |
| **Subscriptions / Suscripciones** | Carrier | Suscripciones activas, renovación y cancelación. |
| **Payments / Pagos** | Ambos | Liquidaciones de flete y compensaciones por cancelación. |
| **Profile / Perfil** | Ambos | Datos de la cuenta, verificación de identidad, conductores y direcciones guardadas. |

Las etiquetas de la navegación principal no exceden de dos a tres palabras, manteniéndose simples y fáciles de escanear tanto en el sidebar de escritorio como en el menú colapsable de la versión Mobile Web.

### 4.2.3. SEO Tags and Meta Tags.

En esta sección se definen los **SEO Tags** y **Meta Tags** que serán implementados en las principales páginas de la experiencia de Trazza, tanto en el Landing Page como en la Web Application. Estos elementos permiten mejorar el posicionamiento del producto en motores de búsqueda y facilitar su descubrimiento por parte de transportistas independientes, dueños de flotas y emprendedores MYPE.

#### Landing Page
| Elemento | Valor |
| :--- | :--- |
| **Title** | Trazza – Return-trip freight for Lima (se traduce con el idioma activo) |
| **Meta Description** | Trazza connects carriers returning with free space to small and medium businesses that need to ship goods across Lima. |
| **Meta Keywords** | Trazza, return-trip freight, carriers, SMEs, logistics, Lima, freight marketplace, cargo |
| **Author** | NexusLibre |

#### Web Application
| Elemento | Valor |
| :--- | :--- |
| **Title** | `Trazza - <vista>`, por ejemplo `Trazza - Dashboard` (se traduce con el idioma activo) |
| **Meta Description** | Trazza connects carriers with empty return trips and MSMEs that need to ship goods in Metropolitan Lima. |
| **Meta Keywords** | Trazza, return-trip freight, carriers, SMEs, logistics, Lima, freight marketplace, cargo |
| **Author** | NexusLibre |


### 4.2.4. Searching Systems.

En esta sección se describen los **mecanismos de búsqueda** que ofrece Trazza para ayudar al usuario a encontrar información dentro del sistema, evitando que se sienta perdido frente al volumen de lotes, rutas y liquidaciones generadas en la operación diaria.

#### Opciones de búsqueda
* **Envíos abiertos (Carrier):** lista las solicitudes de envío abiertas que son compatibles con las rutas de retorno del transportista.
* **Rutas compatibles (Merchant):** para cada solicitud de envío, muestra las rutas de retorno publicadas que pueden transportarla.
* **Ubicación de direcciones:** al publicar una ruta o un envío, el usuario escribe la dirección y marca el punto con un clic en el mapa (Leaflet con teselas de OpenStreetMap), usa la ubicación actual del dispositivo o elige una de sus direcciones guardadas.

#### Criterios y filtros
| Criterio / Filtro | Descripción |
| :--- | :--- |
| **Distancia** | Una ruta y una solicitud son compatibles cuando el punto de recojo y el de entrega quedan a 25 km o menos de la línea de la ruta, con el recojo antes que la entrega. |
| **Ventana de recojo** | La hora de salida de la ruta no puede ser posterior al fin de la ventana de recojo ni más de 24 horas anterior a su inicio. |
| **Capacidad** | El peso y el volumen del envío deben caber en la capacidad libre de la ruta. |
| **Estado** | Solo se sugieren rutas publicadas y solicitudes abiertas. |
| **Viajes activos / cerrados / todos** | Filtro de la vista *Trips* para separar los viajes en curso del historial. |

#### Presentación de resultados y características
* Los resultados se muestran en tablas de Angular Material. Las cargas sugeridas se ordenan por la cercanía del punto de recojo a la ruta y las rutas compatibles, por fecha de salida.
* Cada resultado incluye la información mínima para decidir sin abrir el detalle: ruta (origen → destino), fecha de salida, peso o capacidad libre y estado.
* Se usan etiquetas (*tags*) de color para diferenciar estados (abierto, aceptado, en ruta, completado, cancelado).

### 4.2.5. Navigation Systems.

En esta sección se describen las **acciones y técnicas de navegación** que permiten guiar a los usuarios a través del Landing Page y la Web Application de Trazza, facilitando el cumplimiento de sus objetivos e interacción satisfactoria con el producto.

#### Tipos de navegación
| Tipo | Descripción |
| :--- | :--- |
| **Navegación global** | Menú principal del Landing Page y rutas de entrada por segmento (*I'm a Carrier* / *I'm a Merchant*). |
| **Navegación local (Sidebar)** | Menú lateral fijo de la Web Application (cajón desplegable en móvil) con las opciones del rol activo descritas en la sección 4.2.2. |
| **Navegación jerárquica** | Las vistas de detalle (ruta, oferta o viaje) incluyen un botón *Back* que regresa a la lista de origen. |
| **Navegación contextual** | Acciones disponibles según el estado del elemento (ej. "Aceptar Carga Inmediata", "Confirmar Entrega y Descarga en Destino"). |

#### Recorrido del usuario
* **En el Landing Page:** How it works → For Carriers / For Merchants → Plans → Testimonials → CTA *I'm a Carrier* / *I'm a Merchant* → Registro en la Web Application.
* **En la Web Application (Carrier):** Sign in → Dashboard → My Return Routes (publicar ruta) → Load Suggestions → Offers (negociación y chat) → Active Trip (seguimiento y entrega) → Ratings.
* **En la Web Application (Merchant):** Sign in → Dashboard → Freight Requests (publicar envío) → Find Carriers (rutas compatibles) → Offers → Shipment Tracking (seguimiento y confirmación) → Payments (liquidación del flete) → Ratings.

#### Características del sistema
* Permite una navegación clara y estructurada, manteniendo consistencia entre el Landing Page y la Web Application mediante redirecciones directas de los CTAs.
* Facilita el acceso directo a los módulos principales mediante un sidebar persistente, sin superar un nivel de profundidad para las funciones críticas.
* Reduce la cantidad de pasos necesarios para publicar capacidad o aceptar las cargas compatibles que sugiere la plataforma.
* Se adapta de forma fluida a diferentes dispositivos, desde pantallas de escritorio de 1440px hasta layouts de una sola columna en dispositivos móviles de 390px.
