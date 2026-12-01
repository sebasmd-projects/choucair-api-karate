# Changelog

Formato basado en versionamiento semantico `MAYOR.MENOR.FIX`.

## [0.1.0] - 2026-12-01
### Agregado
- Proyecto Gradle 9.3.1 (wrapper, DSL Groovy) con toolchain Java 21 (Corretto).
- Dependencias: Karate 1.5.2, JUnit 5 y Datafaker 3.0.0.
- Runner paralelo JUnit 5 `RestfulBookerTest` y `karate-config.js` por entorno.
- Helper `DataGenerator` (datos aleatorios), features reutilizables `@ignore`, schemas y plantilla de reserva.
