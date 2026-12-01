@auth
Feature: Autenticacion - POST /auth

  Background:
    * url baseUrl
    * path 'auth'

  @smoke @regression
  Scenario: Generar token con credenciales validas
    Given request { username: '#(credentials.username)', password: '#(credentials.password)' }
    When method post
    Then status 200
    And match response == { token: '#string' }
    And match response.token == '#regex [a-z0-9]{10,}'

  @regression
  Scenario Outline: Credenciales invalidas devuelven Bad credentials - <caso>
    Given request { username: '<usuario>', password: '<clave>' }
    When method post
    Then status 200
    And match response == { reason: 'Bad credentials' }
    And match response contains { reason: '#string' }
    And match response !contains { token: '#notnull' }

    Examples:
      | caso                | usuario | clave       |
      | usuario incorrecto  | noexiste | password123 |
      | clave incorrecta    | admin   | incorrecta  |
      | ambos incorrectos   | foo     | bar         |
