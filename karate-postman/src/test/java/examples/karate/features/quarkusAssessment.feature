Feature: quarkusAssessment

	Scenario: productos
		Given url 'http://localhost:8080/products'
		When method GET

	Scenario: productos
		Given url 'http://localhost:8080/productos'
		And request {    "id": 1,    "nombre": "Laptop",    "precio": 1200.0,    "stock": null}
		When method POST

