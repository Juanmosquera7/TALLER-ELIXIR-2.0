 Code.require_file("consumo_combustible.ex", __DIR__)
 Code.require_file("../util-try.exs", __DIR__)


nombre = UtilTest.input("Ingrese el nombre del conductor: ", :string)
distancia = UtilTest.input("Ingrese la distancia recorrida en kilómetros: ", :float)
litros = UtilTest.input("Ingrese la cantidad de combustible consumido en litros: ", :float)


rendimiento = ConsumoCombustible.calcular_rendimiento(distancia, litros)


UtilTest.show_message(:info, """
Conductor: #{nombre}

Distancia: #{distancia} km
Combustible: #{litros} L
Rendimiento: #{ConsumoCombustible.formatear(rendimiento)} km/L
""")

