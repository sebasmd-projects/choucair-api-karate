@ignore
Feature: Crear token de autenticacion (reutilizable)

  Scenario: Obtener token con credenciales validas
    Given url baseUrl
    And path 'auth'
    And request { username: '#(credentials.username)', password: '#(credentials.password)' }
    When method post
    Then status 200
    And match response.token == '#string'
    * def authToken = response.token
