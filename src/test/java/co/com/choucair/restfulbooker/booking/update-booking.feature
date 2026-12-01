Feature: Actualizacion de reservas - PUT y PATCH /booking/{id}

  Background:
    * url baseUrl
    * def DataGenerator = Java.type('co.com.choucair.restfulbooker.helpers.DataGenerator')
    * callonce read('classpath:co/com/choucair/restfulbooker/common/create-token.feature')
    * def tokenCookie = 'token=' + authToken
    * def reserva = call read('classpath:co/com/choucair/restfulbooker/common/create-booking.feature')
    * def id = reserva.bookingId

  @put @smoke @regression
  Scenario: PUT actualiza totalmente la reserva con token
    * def nuevo = DataGenerator.booking()
    Given path 'booking', id
    And header Cookie = tokenCookie
    And request nuevo
    When method put
    Then status 200
    And match response == read('classpath:schemas/booking-schema.json')
    And match response == nuevo
    Given path 'booking', id
    When method get
    Then status 200
    And match response == nuevo

  @patch @smoke @regression
  Scenario: PATCH actualiza parcialmente la reserva con token
    * def parcial = { firstname: 'Parcial', totalprice: 777 }
    Given path 'booking', id
    And header Cookie = tokenCookie
    And request parcial
    When method patch
    Then status 200
    And match response == read('classpath:schemas/booking-schema.json')
    And match response.firstname == 'Parcial'
    And match response.totalprice == 777
    # Los campos no enviados se conservan
    And match response.lastname == reserva.created.lastname
    And match response.bookingdates == reserva.created.bookingdates
    And match response.depositpaid == reserva.created.depositpaid

  @patch @regression
  Scenario Outline: PATCH de un solo campo - <campo>
    Given path 'booking', id
    And header Cookie = tokenCookie
    And request { '<campo>': <valor> }
    When method patch
    Then status 200
    And match response['<campo>'] == <valor>
    And match response == read('classpath:schemas/booking-schema.json')

    Examples:
      | campo           | valor        |
      | lastname        | 'Actualizado' |
      | totalprice      | 321          |
      | depositpaid     | false        |
      | additionalneeds | 'Late checkout' |

  @put @regression
  Scenario: PUT sin token es rechazado con 403
    Given path 'booking', id
    And request DataGenerator.booking()
    When method put
    Then status 403

  @patch @regression
  Scenario: PATCH sin token es rechazado con 403
    Given path 'booking', id
    And request { firstname: 'SinToken' }
    When method patch
    Then status 403

  @put @regression
  Scenario: PUT con token invalido es rechazado con 403
    Given path 'booking', id
    And header Cookie = 'token=invalido123'
    And request DataGenerator.booking()
    When method put
    Then status 403

  @put @regression
  Scenario: PUT sin token no modifica la reserva
    Given path 'booking', id
    And request DataGenerator.booking()
    When method put
    Then status 403
    Given path 'booking', id
    When method get
    Then status 200
    And match response == reserva.created
