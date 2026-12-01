# Changelog

Formato basado en versionamiento semantico `MAYOR.MENOR.FIX`.

## [0.3.0] - 2026-12-01
### Agregado
- `create-booking.feature`: POST /booking con datos aleatorios (Datafaker), plantilla JSON y Scenario Outline.
- Validacion de schema de respuesta, datos enviados = recibidos y `bookingid` dinamico reutilizado en un GET posterior.
- Escenario negativo: cuerpo sin campos obligatorios (500 del servicio).

## [0.2.0] - 2026-12-01
### Agregado
- `auth.feature`: token valido y credenciales invalidas (`Bad credentials`) con Scenario Outline.
- `get-booking.feature`: listado, filtro por `firstname`, filtro sin resultados, consulta por id y 404.
- Validacion de estructura con schemas fuzzy (`#number`, `#string`, `#regex`).
### Corregido
- `DataGenerator`: se elimina el uso de una API de Datafaker en desuso.

## [0.1.0] - 2026-12-01
### Agregado
- Proyecto Gradle 9.3.1 (wrapper, DSL Groovy) con toolchain Java 21 (Corretto).
- Dependencias: Karate 1.5.2, JUnit 5 y Datafaker 3.0.0.
- Runner paralelo JUnit 5 `RestfulBookerTest` y `karate-config.js` por entorno.
- Helper `DataGenerator` (datos aleatorios), features reutilizables `@ignore`, schemas y plantilla de reserva.
