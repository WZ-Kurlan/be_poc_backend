@Product
Feature: quarkus integration test

  Scenario: Checking products endpoint
    Given url 'http://localhost:8080'
    And path 'products'
    When method get
    Then status 200
    And match responseType == 'json'
    And assert response.length > 1


  Scenario: Checking first element from json response products endpoint
    Given url 'http://localhost:8080'
    And path 'products'
    When method get
    Then status 200
    And match responseType == 'json'
    And match response[0] == {id:'#number',name:'#string',price:'#number',stock:'#present'}


  Scenario: Checking an array from json response products endpoint
    Given url 'http://localhost:8080'
    And path 'products'
    When method get
    Then status 200
    And match responseType == 'json'
    And match each response == {id:'#number',name:'#string',price:'#number',stock:'#present'}
    * print "RESPONSE:", response

  Scenario: Checking create product endpoint
    Given url 'http://localhost:8080'
    And path 'products'
    And request { id: 101, name: 'Smartphone Pro X', price: 899.99, stock: 150 }
    When method post
    Then status 201
    And match responseType == 'json'
    And match response == {id:'#number',name:'#string',price:'#number',stock:'#present'}
    * print "RESPONSE:", response