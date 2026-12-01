package co.com.choucair.restfulbooker.helpers;

import java.time.LocalDate;
import java.util.LinkedHashMap;
import java.util.Map;
import net.datafaker.Faker;

/** Genera datos aleatorios de reservas; se usa desde Karate via Java interop. */
public final class DataGenerator {

    private static final Faker FAKER = new Faker();
    private static final String[] NECESIDADES = {"Breakfast", "Dinner", "Late checkout", "Parking", "None"};

    private DataGenerator() {
    }

    public static String firstName() {
        return FAKER.name().firstName().replaceAll("[^A-Za-z]", "");
    }

    public static String lastName() {
        return FAKER.name().lastName().replaceAll("[^A-Za-z]", "");
    }

    public static Map<String, Object> booking() {
        LocalDate checkin = LocalDate.now().plusDays(FAKER.number().numberBetween(1, 60));
        LocalDate checkout = checkin.plusDays(FAKER.number().numberBetween(1, 15));
        Map<String, Object> dates = new LinkedHashMap<>();
        dates.put("checkin", checkin.toString());
        dates.put("checkout", checkout.toString());

        Map<String, Object> body = new LinkedHashMap<>();
        body.put("firstname", firstName());
        body.put("lastname", lastName());
        body.put("totalprice", FAKER.number().numberBetween(100, 1000));
        body.put("depositpaid", FAKER.bool().bool());
        body.put("bookingdates", dates);
        body.put("additionalneeds", NECESIDADES[FAKER.number().numberBetween(0, NECESIDADES.length)]);
        return body;
    }
}
