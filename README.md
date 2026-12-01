# choucair-api-karate

[![CI](https://github.com/sebasmd-projects/choucair-api-karate/actions/workflows/ci.yml/badge.svg)](https://github.com/sebasmd-projects/choucair-api-karate/actions/workflows/ci.yml)

Automatizacion de pruebas de API sobre [Restful-Booker](https://restful-booker.herokuapp.com) con **Karate**, **JUnit 5** y **Gradle**. Cubre los metodos GET, POST, PUT, PATCH y DELETE, ademas de escenarios negativos, validacion de codigos HTTP, de estructura (schemas) y de datos, con datos dinamicos y reutilizacion de features.

## Stack

| Componente | Version |
|---|---|
| Java (Amazon Corretto) | 21 |
| Gradle (wrapper) | 9.3.1 |
| Karate (`io.karatelabs:karate-junit5`) | 1.5.2 |
| JUnit Jupiter | 5.11.4 |
| Datafaker (`net.datafaker:datafaker`) | 3.0.0 |
| CI | GitHub Actions |

## Estructura

```
.
├── build.gradle / settings.gradle / gradlew(.bat)
├── .github/workflows/ci.yml             Pipeline de integracion continua
├── .run/*.run.xml                       Configuraciones Gradle de IntelliJ (todas y por tag)
├── CHANGELOG.md
└── src/test
    ├── java
    │   ├── karate-config.js             baseUrl por entorno, credenciales, headers, timeouts y retry
    │   └── co/com/choucair/restfulbooker
    │       ├── RestfulBookerTest.java   Runner JUnit 5 paralelo (failCount == 0)
    │       ├── helpers/DataGenerator.java   Datos aleatorios con Datafaker (Java interop)
    │       ├── auth/auth.feature
    │       ├── common/create-token.feature      @ignore, reutilizable con callonce
    │       ├── common/create-booking.feature    @ignore, reutilizable con call
    │       └── booking/
    │           ├── get-booking.feature
    │           ├── create-booking.feature
    │           ├── update-booking.feature
    │           ├── delete-booking.feature
    │           └── booking-lifecycle.feature
    └── resources
        ├── schemas/   booking-schema.json, booking-response-schema.json, booking-ids-schema.json
        └── data/      booking-template.json
```

## Prerrequisitos

- **Amazon Corretto 21** (JDK) con `JAVA_HOME` apuntando a el.
- **Git**.
- **IntelliJ IDEA** (opcional). El plugin **Karate** es opcional y solo aporta resaltado y ejecucion de `.feature` desde el IDE.
- Acceso a internet hacia `https://restful-booker.herokuapp.com` y Maven Central.

No es necesario instalar Gradle: se usa el wrapper (`gradlew`).

## Ejecucion

Linux / macOS:

```bash
git clone https://github.com/sebasmd-projects/choucair-api-karate.git
cd choucair-api-karate
./gradlew clean test
```

Windows (PowerShell o CMD):

```powershell
.\gradlew.bat clean test
```

### Por tags

Tags disponibles: `@smoke`, `@regression`, `@auth`, `@get`, `@post`, `@put`, `@patch`, `@delete`, `@e2e`.

```bash
# Linux / macOS
./gradlew clean test -Dkarate.options="--tags @smoke"
./gradlew clean test -Dkarate.options="--tags @post,@put"      # OR
./gradlew clean test -Dkarate.options="--tags @regression --tags ~@delete"
```

```powershell
# Windows PowerShell (comillas alrededor de todo el argumento)
.\gradlew.bat clean test "-Dkarate.options=--tags @smoke"
```

### Entorno e hilos

```bash
./gradlew clean test -Dkarate.env=dev          # por defecto: dev
./gradlew clean test -Dkarate.threads=2        # hilos del runner paralelo (por defecto 4)
```

`karate-config.js` define el `baseUrl` segun `karate.env`; para apuntar a otro servidor se agrega un bloque `if (env === '...')`.

### Desde IntelliJ

La carpeta `.run/` incluye configuraciones compartidas ("Todas las pruebas" y una por tag, por ejemplo "Pruebas @smoke"). Aparecen automaticamente al abrir el proyecto como proyecto Gradle.

## Reportes

Tras la ejecucion se generan en `build/karate-reports/`:

- `karate-summary.html`: resumen navegable (abrir en el navegador).
- `karate-summary-json.txt`: resumen en JSON (lo usa el pipeline).
- Un `.html` por feature y los JSON en formato Cucumber (`*.json`).

El reporte estandar de Gradle queda en `build/reports/tests/test/index.html`.

## Integracion continua

El workflow [`ci.yml`](.github/workflows/ci.yml) se ejecuta en GitHub Actions (`ubuntu-latest`) con Corretto 21 en cada `push` y `pull_request` a `main`, de forma manual (`workflow_dispatch`) y a diario (cron). Publica un resumen en la pagina del run y sube `build/karate-reports` como artefacto `karate-reports`.

## Cobertura

| Metodo | Endpoint | Validacion | Feature |
|---|---|---|---|
| POST | `/auth` | 200, token generado (`#string`); credenciales invalidas devuelven `Bad credentials` (Scenario Outline) | `auth.feature` |
| GET | `/booking` | 200, lista con schema `booking-ids-schema.json` | `get-booking.feature` |
| GET | `/booking?firstname=` | 200, contiene el id de la reserva creada; filtro sin coincidencias devuelve `[]` | `get-booking.feature` |
| GET | `/booking/{id}` | 200, schema y datos iguales a los enviados; 404 para ids inexistentes | `get-booking.feature` |
| POST | `/booking` | 200, schema, datos enviados = recibidos, `bookingid` dinamico y reutilizado en un GET; 500 con cuerpo incompleto | `create-booking.feature` |
| PUT | `/booking/{id}` (token) | 200, actualizacion total verificada con GET | `update-booking.feature` |
| PATCH | `/booking/{id}` (token) | 200, actualizacion parcial conservando los demas campos | `update-booking.feature` |
| DELETE | `/booking/{id}` (token) | 201; GET posterior 404; segundo DELETE 405 | `delete-booking.feature` |
| Negativos | PUT, PATCH y DELETE sin token o con token invalido | 403 y la reserva no cambia | `update-booking.feature`, `delete-booking.feature` |
| E2E | crear, consultar, PUT, PATCH, DELETE, 404 | flujo completo | `booking-lifecycle.feature` |

Total: 33 escenarios (incluyendo filas de Scenario Outline).

## Notas sobre el servicio

Restful-Booker es un servicio publico de demostracion que comparte datos entre usuarios y a veces responde lento o con errores 5xx. Por eso `karate-config.js` define `connectTimeout`, `readTimeout` y `retry` acotados, y las pruebas crean sus propias reservas en lugar de depender de datos existentes. Los fallos reales no se ocultan: el runner exige `failCount == 0`.

## Versionamiento

Semantico `MAYOR.MENOR.FIX`. Cada version se registra en [`CHANGELOG.md`](CHANGELOG.md) y se etiqueta como `vMAYOR.MENOR.FIX`. Formato de commit:

```
MAYOR.MENOR.FIX Titulo: breve descripcion

* cambio
* cambio
```
