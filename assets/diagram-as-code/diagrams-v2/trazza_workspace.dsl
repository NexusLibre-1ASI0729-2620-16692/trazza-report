workspace "Trazza" "C4 model of the Trazza logistics platform (NexusLibre): connects carriers with empty return trips and small/medium entrepreneurs who need to ship goods in Lima." {

    model {

        # ---------------------------------------------------------------
        # People
        # ---------------------------------------------------------------
        carrier = person "Ground Freight Carrier" "Independent driver or owner of a small fleet. Publishes return routes and available capacity, accepts loads, negotiates the rate and confirms the freight payment." "Person"
        entrepreneur = person "Small / Medium Entrepreneur" "Owner of an MSME who posts shipment requests, looks for reliable carriers, tracks their goods, records the freight payment and rates the service." "Person"

        # ---------------------------------------------------------------
        # External systems (OpenStreetMap ecosystem)
        # Identity verification (RENIEC), subscription charges and IoT telemetry
        # are simulated inside the platform, so they are not external systems.
        # ---------------------------------------------------------------
        osmTiles = softwareSystem "OpenStreetMap Tile Service" "Serves the OpenStreetMap map tiles that the web application draws with Leaflet." "External"
        nominatim = softwareSystem "Nominatim Geocoding Service" "OpenStreetMap geocoding service that turns addresses into coordinates and coordinates into addresses." "External"
        osrm = softwareSystem "OSRM Routing Service" "Open Source Routing Machine server that computes the street route between pickup and delivery points." "External"

        # ---------------------------------------------------------------
        # Software system: Trazza Platform
        # ---------------------------------------------------------------
        trazza = softwareSystem "Trazza Platform" "Platform that matches carriers' idle capacity with entrepreneurs' shipments, tracks trips in real time, records freight settlements and manages monitoring subscriptions and reputation." {

            landing = container "Landing Page" "Static website presenting the value proposition for each segment (carrier and entrepreneur), testimonials, and links to sign up and log in." "HTML5, CSS3, JavaScript" "Static Site"

            webHosting = container "Web Hosting Server" "Hosts and serves the static files (HTML, CSS, JS) of the Single-Page Application." "AWS Amplify Hosting"

            webapp = container "Single-Page Application" "Application that runs in the user's browser and delivers all of Trazza's functionality." "Angular, TypeScript, Angular Material, Leaflet" "Web Browser" {

                webIam = component "IAM & Profiles (Frontend)" "Sign up, login, session, identity verification, carrier and merchant profiles, vehicles, drivers and saved addresses." "Angular Bounded Context Module"
                webMatch = component "Matchmaking & Routing (Frontend)" "Return route and shipment request publishing, compatible suggestions, rate proposals and negotiation chat." "Angular Bounded Context Module"
                webMonitor = component "Service Execution & Monitoring (Frontend)" "Trip lifecycle, live map, GPS tracking and GPS simulator, deviation alerts, incidents and IoT devices." "Angular Bounded Context Module"
                webPayment = component "Payment & Billing (Frontend)" "Plans, monitoring subscriptions, freight settlements and cancellation compensations." "Angular Bounded Context Module"
                webReputation = component "Loyalty & Reputation (Frontend)" "Mutual ratings, reputation summary and loyalty points." "Angular Bounded Context Module"
                webShared = component "Shared Kernel (Frontend)" "Base API client with JWT, layout, i18n, map picker and route map (Leaflet), geocoding (Nominatim) and routing (OSRM) clients." "Angular Shared Module"
            }

            api = container "API Application" "RESTful Web Services that expose Trazza's business logic, secure endpoints with JWT and run the matching and tracking rules. Documented with OpenAPI (Swagger UI)." "Java, Spring Boot" "API" {

                apiIam = component "IAM & Profiles" "Sign up, JWT authentication and refresh tokens, simulated RENIEC identity verification, profiles, vehicles, drivers and saved addresses." "Spring Boot Bounded Context (Interfaces, Application, Domain, Infrastructure)"
                apiMatch = component "Matchmaking & Routing" "Core Domain: return routes and shipment requests, compatible suggestions by route corridor, rate proposals and negotiation chat." "Spring Boot Bounded Context (Interfaces, Application, Domain, Infrastructure)"
                apiMonitor = component "Service Execution & Monitoring" "Core Domain: trip lifecycle, tracking points, route deviation detection, incidents and IoT devices loaned to vehicles." "Spring Boot Bounded Context (Interfaces, Application, Domain, Infrastructure)"
                apiPayment = component "Payment & Billing" "Plans, monitoring subscriptions with simulated charges, freight settlements and cancellation compensations." "Spring Boot Bounded Context (Interfaces, Application, Domain, Infrastructure)"
                apiReputation = component "Loyalty & Reputation" "Mutual ratings, reputation summaries and loyalty points." "Spring Boot Bounded Context (Interfaces, Application, Domain, Infrastructure)"
                apiShared = component "Shared Kernel" "Shared value objects (such as GeoLocation with local distance calculation), JPA auditing, transactions and REST error handling." "Spring Boot Shared Module"
            }

            db = container "Database" "Stores users, profiles, vehicles, drivers, addresses, return routes, shipment requests, proposals, trips, tracking points, incidents, subscriptions, settlements, ratings and loyalty points." "MySQL" "Database"
        }

        # ---------------------------------------------------------------
        # Relationships: Context
        # ---------------------------------------------------------------
        carrier -> trazza "Publishes return routes, receives suggested loads, negotiates rates, runs the trip and confirms the freight payment"
        entrepreneur -> trazza "Requests shipments, finds carriers, tracks goods, records the freight payment and rates the service"

        trazza -> osmTiles "Loads map tiles" "HTTPS"
        trazza -> nominatim "Geocodes addresses and coordinates" "HTTPS/JSON"
        trazza -> osrm "Retrieves street routes between stops" "HTTPS/JSON"

        # ---------------------------------------------------------------
        # Relationships: Containers
        # ---------------------------------------------------------------
        carrier -> landing "Learns about the platform's benefits" "HTTPS"
        entrepreneur -> landing "Learns about the platform's benefits" "HTTPS"
        carrier -> webapp "Manages routes, loads, trips and subscriptions" "HTTPS"
        entrepreneur -> webapp "Manages shipments, tracks goods and records payments" "HTTPS"

        landing -> webHosting "Redirects to sign up and login" "HTTPS"
        webHosting -> webapp "Delivers the Single-Page Application to the user's browser" "HTTPS"
        webapp -> api "Consumes business services" "JSON/HTTPS (REST + JWT)"
        api -> db "Reads and writes data" "SQL/TCP (Spring Data JPA)"
        webapp -> osmTiles "Loads map tiles with Leaflet" "HTTPS"
        webapp -> nominatim "Searches addresses and reverse-geocodes points" "HTTPS/JSON"
        webapp -> osrm "Retrieves the street route between stops" "HTTPS/JSON"

        # ---------------------------------------------------------------
        # Relationships: Single-Page Application components
        # ---------------------------------------------------------------
        webIam -> api "Sign up, login, identity, profiles, fleet and addresses" "JSON/HTTPS (REST + JWT)"
        webMatch -> api "Routes, requests, suggestions, proposals and chat" "JSON/HTTPS (REST + JWT)"
        webMonitor -> api "Trips, tracking points, alerts, incidents and devices" "JSON/HTTPS (REST + JWT)"
        webPayment -> api "Plans, subscriptions, settlements and compensations" "JSON/HTTPS (REST + JWT)"
        webReputation -> api "Ratings, reputation and loyalty points" "JSON/HTTPS (REST + JWT)"

        webMatch -> webIam "Reads the session, vehicles and saved addresses"
        webMonitor -> webIam "Reads the session and drivers"
        webPayment -> webIam "Reads the session and vehicles"
        webMonitor -> webReputation "Opens the rating of a completed trip"

        webIam -> webShared "Uses the API client and the map picker"
        webMatch -> webShared "Uses the API client, map picker and route map"
        webMonitor -> webShared "Uses the API client and route map"
        webPayment -> webShared "Uses the API client"
        webReputation -> webShared "Uses the API client"

        webShared -> osmTiles "Loads map tiles with Leaflet" "HTTPS"
        webShared -> nominatim "Searches addresses and reverse-geocodes points" "HTTPS/JSON"
        webShared -> osrm "Retrieves the street route between stops" "HTTPS/JSON"

        # ---------------------------------------------------------------
        # Relationships: API Application components
        # ---------------------------------------------------------------
        webapp -> apiIam "Authentication, identity, profiles and fleet" "JSON/HTTPS (REST + JWT)"
        webapp -> apiMatch "Routes, requests, proposals and chat" "JSON/HTTPS (REST + JWT)"
        webapp -> apiMonitor "Trips, tracking points and incidents" "JSON/HTTPS (REST + JWT)"
        webapp -> apiPayment "Subscriptions and settlements" "JSON/HTTPS (REST + JWT)"
        webapp -> apiReputation "Ratings and loyalty points" "JSON/HTTPS (REST + JWT)"

        apiIam -> db "Reads and writes users, profiles, fleet and addresses" "SQL/TCP (Spring Data JPA)"
        apiMatch -> db "Reads and writes routes, requests and proposals" "SQL/TCP (Spring Data JPA)"
        apiMonitor -> db "Reads and writes trips, tracking points, incidents and devices" "SQL/TCP (Spring Data JPA)"
        apiPayment -> db "Reads and writes subscriptions, settlements and compensations" "SQL/TCP (Spring Data JPA)"
        apiReputation -> db "Reads and writes ratings and loyalty points" "SQL/TCP (Spring Data JPA)"

        apiMatch -> apiIam "Queries profiles, vehicles and addresses (ACL facade)"
        apiMatch -> apiMonitor "Creates the trip when a proposal is accepted (ACL facade)"
        apiMonitor -> apiIam "Queries profiles, vehicles and drivers (ACL facade)"
        apiMonitor -> apiMatch "Queries the accepted proposal and route (ACL facade)"
        apiMonitor -> apiPayment "Creates the settlement or compensation of a trip (ACL facade)"
        apiMonitor -> apiReputation "Awards loyalty points when a trip closes (ACL facade)"
        apiPayment -> apiIam "Queries profiles and vehicles (ACL facade)"
        apiPayment -> apiMonitor "Loans and recovers IoT devices (ACL facade)"
        apiReputation -> apiIam "Queries profiles (ACL facade)"
        apiReputation -> apiMonitor "Verifies the trip is completed (ACL facade)"

        apiIam -> apiShared "Uses shared value objects and infrastructure"
        apiMatch -> apiShared "Uses GeoLocation distances for route corridors"
        apiMonitor -> apiShared "Uses GeoLocation distances for deviation detection"
        apiPayment -> apiShared "Uses shared value objects and infrastructure"
        apiReputation -> apiShared "Uses shared value objects and infrastructure"

        # ---------------------------------------------------------------
        # Deployment
        # ---------------------------------------------------------------
        production = deploymentEnvironment "Production" {

            deploymentNode "AWS Amplify" "Static hosting" "AWS Amplify Hosting" {
                containerInstance landing
                containerInstance webHosting
            }

            deploymentNode "Amazon CloudFront" "HTTPS entry point for the API" "Amazon CloudFront" {
                deploymentNode "Amazon EC2" "Application server" "Amazon EC2 (Linux), Java 21" {
                    containerInstance api
                }
            }

            deploymentNode "Amazon RDS" "Managed relational database" "Amazon RDS for MySQL 8" {
                containerInstance db
            }
        }
    }

    views {

        systemContext trazza "SystemContext" "System Context diagram (Level 1) of the Trazza Platform." {
            include *
            autoLayout lr
        }

        container trazza "Containers" "Container diagram (Level 2) of the Trazza Platform." {
            include *
            autoLayout lr
        }

        component webapp "Components-SPA" "Component diagram (Level 3): Single-Page Application, divided by Bounded Contexts." {
            include *
            autoLayout lr
        }

        component api "Components-API" "Component diagram (Level 3): API Application, divided by Bounded Contexts." {
            include *
            autoLayout lr
        }

        deployment trazza "Production" "Deployment" "Deployment diagram of the Trazza Platform on AWS." {
            include *
            autoLayout lr
        }

        styles {
            element "Element" {
                color #1168bd
                stroke #1168bd
                strokeWidth 5
                shape roundedbox
            }
            element "Person" {
                color #2d8000
                stroke #2d8000
                shape person
            }
            element "External" {
                color #c0111f
                stroke #c0111f
            }
            element "Future" {
                border dashed
            }
            element "Static Site" {
                shape folder
            }
            element "Web Browser" {
                shape webbrowser
            }
            element "API" {
                shape hexagon
            }
            element "Database" {
                shape cylinder
            }
            element "Boundary" {
                strokeWidth 5
            }
            relationship "Relationship" {
                thickness 4
                color #444444
            }
        }
    }
}