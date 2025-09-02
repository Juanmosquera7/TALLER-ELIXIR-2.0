

Code.require_file("inventario_libreria.ex", __DIR__)
Code.require_file("../util-try.exs", __DIR__)


titulo = UtilTest.input("Ingrese el título del libro: ", :string)
cantidad = UtilTest.input("Ingrese la cantidad de unidades disponibles: ", :integer)
precio_unitario = UtilTest.input("Ingrese el precio unitario: ", :float)


valor_total = InventarioLibreria.calcular_valor_total(cantidad, precio_unitario)


UtilTest.show_message(:info, """
El libro "#{titulo}" tiene #{cantidad} unidades, con un valor total de $#{InventarioLibreria.formatear_precio(valor_total)}.
""") 
