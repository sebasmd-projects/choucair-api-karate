@ignore
Feature: Crear una reserva con datos aleatorios (reutilizable)

  Scenario: Crear reserva y exponer bookingid y datos enviados
    * def DataGenerator = Java.type('co.com.choucair.restfulbooker.helpers.DataGenerator')
    * def payload = karate.get('bookingData') || DataGenerator.booking()
    Given url baseUrl
    And path 'booking'
    And request payload
    When method post
    Then status 200
    And match response.bookingid == '#number'
    * def bookingId = response.bookingid
    * def created = response.booking
