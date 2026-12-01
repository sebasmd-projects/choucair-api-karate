package co.com.choucair.restfulbooker;

import static org.junit.jupiter.api.Assertions.assertEquals;

import com.intuit.karate.Results;
import com.intuit.karate.Runner;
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
        assertEquals(0, results.getFailCount(), results.getErrorMessages());
    }
}
