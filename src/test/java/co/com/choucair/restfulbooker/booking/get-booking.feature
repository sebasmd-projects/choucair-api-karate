@get
Feature: Consulta de reservas - GET /booking

  Background:
    * url baseUrl

  @smoke @regression
  Scenario: Listar todas las reservas devuelve ids con el schema esperado
    Given path 'booking'
    When method get
    Then status 200
    And match response == '#[_ > 0]'
    And match each response == read('classpath:schemas/booking-ids-schema.json')

  @regression
  Scenario: Filtrar reservas por firstname devuelve la reserva creada
    * def nombre = 'Karate' + java.util.UUID.randomUUID().toString().substring(0, 8).replaceAll('[^a-zA-Z]', 'x')
    * def DataGenerator = Java.type('co.com.choucair.restfulbooker.helpers.DataGenerator')
    * def bookingData = DataGenerator.booking()
    * set bookingData.firstname = nombre
    * def reserva = call read('classpath:co/com/choucair/restfulbooker/common/create-booking.feature') { bookingData: '#(bookingData)' }
    Given path 'booking'
    And param firstname = nombre
    When method get
    Then status 200
    And match each response == read('classpath:schemas/booking-ids-schema.json')
    And match response contains { bookingid: '#(reserva.bookingId)' }

  @regression
  Scenario: Filtrar por un nombre inexistente devuelve lista vacia
    Given path 'booking'
    And param firstname = 'NombreQueNoExiste' + java.lang.System.currentTimeMillis()
    When method get
    Then status 200
    And match response == []

  @smoke @regression
  Scenario: Consultar una reserva por id valida estructura y datos
    * def reserva = call read('classpath:co/com/choucair/restfulbooker/common/create-booking.feature')
    Given path 'booking', reserva.bookingId
    When method get
    Then status 200
    And match response == read('classpath:schemas/booking-schema.json')
    And match response == reserva.created

  @regression
  Scenario Outline: Consultar un id inexistente devuelve 404 - <caso>
    Given path 'booking', '<id>'
    When method get
    Then status 404

    Examples:
      | caso              | id          |
      | id muy grande     | 99999999999 |
      | id no numerico    | abc         |
