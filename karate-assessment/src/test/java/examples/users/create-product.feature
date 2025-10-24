@ignore
Feature: Reutilizable para crear productos

  Scenario: Imprimir el nombre de cada producto

    * print 'Procesando producto desde el loop:', currentProduct


    Given url 'http://localhost:8080'
    And path 'products'
    And request { "id": "#(currentProduct.id)", "name": "#(currentProduct.name)", "price": "#(currentProduct.price)", "stock": "#(currentProduct.stock)" }
    When method post
    Then status 201
    And match responseType == 'json'
    And match response == {id:'#number',name:'#string',price:'#number',stock:'#present'}