@delete
Feature: Eliminacion de reservas - DELETE /booking/{id}

  Background:
    * url baseUrl
    * callonce read('classpath:co/com/choucair/restfulbooker/common/create-token.feature')
    * def tokenCookie = 'token=' + authToken
    * def reserva = call read('classpath:co/com/choucair/restfulbooker/common/create-booking.feature')
    * def id = reserva.bookingId

  @smoke @regression
  Scenario: DELETE con token responde 201 y la reserva deja de existir
    Given path 'booking', id
    And header Cookie = tokenCookie
    When method delete
    Then status 201
    Given path 'booking', id
    When method get
    Then status 404

  @regression
  Scenario: DELETE sin token es rechazado con 403 y la reserva se conserva
    Given path 'booking', id
    When method delete
    Then status 403
    Given path 'booking', id
    When method get
    Then status 200
    And match response == reserva.created

  @regression
  Scenario: DELETE con token invalido es rechazado con 403
    Given path 'booking', id
    And header Cookie = 'token=invalido123'
    When method delete
    Then status 403

  @regression
  Scenario: Eliminar dos veces la misma reserva falla la segunda vez
    Given path 'booking', id
    And header Cookie = tokenCookie
    When method delete
    Then status 201
    Given path 'booking', id
    And header Cookie = tokenCookie
    When method delete
    Then status 405
