package co.com.choucair.restfulbooker;

import static org.junit.jupiter.api.Assertions.assertEquals;

import com.intuit.karate.Results;
import com.intuit.karate.Runner;
import java.nio.file.Path;
import java.nio.file.Paths;
import org.junit.jupiter.api.Test;

/**
 * Runner paralelo de la suite Restful-Booker.
 * Se pueden filtrar escenarios con: -Dkarate.options="--tags @smoke"
 */
class RestfulBookerTest {

    @Test
    void ejecutarSuite() {
        int hilos = Integer.getInteger("karate.threads", 4);
        Results results = Runner.path("classpath:co/com/choucair/restfulbooker")
                .tags("~@ignore")
                .outputCucumberJson(true)
                .reportDir("build/karate-reports")
                .parallel(hilos);
        imprimirRutaReporte();
        assertEquals(0, results.getFailCount(), results.getErrorMessages());
    }

    /** Imprime un enlace file:/// al resumen para abrirlo con un clic desde la consola de IntelliJ. */
    private static void imprimirRutaReporte() {
        Path resumen = Paths.get("build", "karate-reports", "karate-summary.html").toAbsolutePath().normalize();
        System.out.println();
        System.out.println("Reporte Karate: " + resumen.toUri().toString().replace("file:/", "file:///").replace("file://///", "file:///"));
        System.out.println();
    }
}
