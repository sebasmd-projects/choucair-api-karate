"""Genera un resumen en Markdown a partir de build/karate-reports/karate-summary-json.txt."""
import json
import sys

ruta = sys.argv[1] if len(sys.argv) > 1 else "build/karate-reports/karate-summary-json.txt"
try:
    d = json.load(open(ruta, encoding="utf-8"))
except (OSError, ValueError):
    print("## Resultados de Karate")
    print("")
    print("No se genero el resumen de Karate.")
    sys.exit(0)

print("## Resultados de Karate")
print("")
print("| Metrica | Valor |")
print("|---|---|")
print("| Features ejecutados | %d |" % (d.get("featuresPassed", 0) + d.get("featuresFailed", 0)))
print("| Escenarios exitosos | %d |" % d.get("scenariosPassed", 0))
print("| Escenarios fallidos | %d |" % d.get("scenariosfailed", 0))
print("| Entorno | %s |" % d.get("env", ""))
print("| Tiempo total (ms) | %d |" % d.get("elapsedTime", 0))
print("")
print("| Feature | Exitosos | Fallidos |")
print("|---|---|---|")
for x in d.get("featureSummary", []):
    print("| %s | %s | %s |" % (x.get("packageQualifiedName", x.get("name", "")),
                               x.get("passedCount", 0), x.get("failedCount", 0)))
