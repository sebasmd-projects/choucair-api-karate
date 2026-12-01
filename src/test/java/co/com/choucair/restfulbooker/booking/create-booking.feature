@post
Feature: Creacion de reservas - POST /booking

  Background:
    * url baseUrl
    * path 'booking'
    * def DataGenerator = Java.type('co.com.choucair.restfulbooker.helpers.DataGenerator')

  @smoke @regression
  Scenario: Crear una reserva con datos aleatorios y validar schema
    * def payload = DataGenerator.booking()
    Given request payload
    When method post
    Then status 200
    And match response == read('classpath:schemas/booking-response-schema.json')
    And match response.booking == payload
    And assert response.bookingid > 0

  @regression
  Scenario: El bookingid es dinamico y distinto en cada creacion
    * def primera = call read('classpath:co/com/choucair/restfulbooker/common/create-booking.feature')
    * def segunda = call read('classpath:co/com/choucair/restfulbooker/common/create-booking.feature')
    * match primera.bookingId != segunda.bookingId

  @regression
  Scenario: El id generado permite recuperar la reserva con los mismos datos
    * def payload = DataGenerator.booking()
    Given request payload
    When method post
    Then status 200
    * def nuevoId = response.bookingid
    Given url baseUrl
    And path 'booking', nuevoId
    When method get
    Then status 200
    And match response == payload

  @regression
  Scenario: Crear una reserva a partir de la plantilla JSON
    * def payload = read('classpath:data/booking-template.json')
    Given request payload
    When method post
    Then status 200
    And match response.bookingid == '#number'
    And match response.booking == payload

  @regression
  Scenario Outline: Crear reservas con distintos datos - <firstname> <lastname>
    * def payload =
      """
      {
        "firstname": "<firstname>",
        "lastname": "<lastname>",
        "totalprice": <precio>,
        "depositpaid": <deposito>,
        "bookingdates": { "checkin": "<checkin>", "checkout": "<checkout>" },
        "additionalneeds": "<extras>"
      }
      """
    Given request payload
    When method post
    Then status 200
    And match response == read('classpath:schemas/booking-response-schema.json')
    And match response.booking.firstname == '<firstname>'
    And match response.booking.totalprice == <precio>
    And match response.booking.depositpaid == <deposito>
    And match response.booking.bookingdates == { checkin: '<checkin>', checkout: '<checkout>' }

    Examples:
      | firstname | lastname | precio | deposito | checkin    | checkout   | extras    |
      | Ana       | Torres   | 250    | true     | 2026-03-01 | 2026-03-05 | Breakfast |
      | Luis      | Gomez    | 480    | false    | 2026-04-10 | 2026-04-12 | Parking   |
      | Maria     | Rojas    | 999    | true     | 2026-05-20 | 2026-05-30 | Dinner    |

  @regression
  Scenario: Una reserva sin campos obligatorios es rechazada con error del servidor
    Given request { lastname: 'SinNombre' }
    When method post
    Then status 500
