@ProcessData
Feature: Recurrent create product

  Background:
    # 1. Lee el archivo CSV.
    * def datos = read('data.csv')
    * print 'Datos cargados:', datos

  Scenario: Procesar cada producto usando un loop

    # 1. Define una función que será ejecutada para cada elemento de la lista 'datos'.
    #    - 'producto' es el nombre que le damos a cada elemento durante la iteración.
    #    - 'karate.call' llama al otro feature.
    #    - El segundo argumento de 'call' es un JSON donde pasamos el elemento actual
    #      con un nombre claro, por ejemplo: { productoActual: producto }.
    * def processProduct =
      """
      function(product) {
        karate.call('create-product.feature', { currentProduct: product });
      }
      """

    # 2. Ejecuta la función 'procesarProducto' para cada elemento en la lista 'datos'.
    * karate.forEach(datos, processProduct)