@e2e
Feature: Ciclo de vida de una reserva (E2E)

  Scenario: Crear, consultar, actualizar total y parcialmente, eliminar y verificar 404
    * url baseUrl
    * def DataGenerator = Java.type('co.com.choucair.restfulbooker.helpers.DataGenerator')
    * def token = call read('classpath:co/com/choucair/restfulbooker/common/create-token.feature')
    * def tokenCookie = 'token=' + token.authToken

    # 1. Crear
    * def inicial = DataGenerator.booking()
    Given path 'booking'
    And request inicial
    When method post
    Then status 200
    And match response == read('classpath:schemas/booking-response-schema.json')
    * def id = response.bookingid

    # 2. Consultar
    Given path 'booking', id
    When method get
    Then status 200
    And match response == inicial

    # 3. PUT (actualizacion total)
    * def total = DataGenerator.booking()
    Given path 'booking', id
    And header Cookie = tokenCookie
    And request total
    When method put
    Then status 200
    And match response == total

    # 4. PATCH (actualizacion parcial)
    Given path 'booking', id
    And header Cookie = tokenCookie
    And request { firstname: 'E2E', totalprice: 1234 }
    When method patch
    Then status 200
    And match response.firstname == 'E2E'
    And match response.totalprice == 1234
    And match response.lastname == total.lastname

    # 5. Verificar estado final
    Given path 'booking', id
    When method get
    Then status 200
    And match response.firstname == 'E2E'

    # 6. Eliminar y confirmar 404
    Given path 'booking', id
    And header Cookie = tokenCookie
    When method delete
    Then status 201
    Given path 'booking', id
    When method get
    Then status 404
