Code.require_file("costo_envio.ex", __DIR__)
Code.require_file("../util-try.exs", __DIR__)

# Pedir datos al usuario usando las funciones de UtilTest
nombre_cliente = UtilTest.input("Ingrese el nombre del cliente: ", :string)
peso_paquete = UtilTest.input("Ingrese el peso del paquete en kg: ", :float)

# Mostrar opciones de tipo de envío
UtilTest.show_message(:info, """
Tipos de envío disponibles:
1. Económico (puede escribir: 1, económico, ECONOMICO, etc.)
2. Express (puede escribir: 2, express, EXPRESS, etc.)
3. Internacional (puede escribir: 3, internacional, INTERNACIONAL, etc.)

El programa acepta números, texto completo o abreviado, sin importar mayúsculas/minúsculas.
""")

tipo_envio = UtilTest.input("Ingrese el tipo de envío: ", :string)

# Calcular el costo usando las tres implementaciones
resultado = CostoEnvio.calcular_costo(nombre_cliente, peso_paquete, tipo_envio)

# Mostrar resultado final
{cliente, peso, tipo, costo} = resultado
UtilTest.show_message(:success, """
=== RESUMEN DEL ENVÍO ===
Cliente: #{cliente}
Peso del paquete: #{peso} kg
Tipo de envío: #{String.capitalize(tipo)}
Costo total: $#{:erlang.float_to_binary(costo, decimals: 0)} COP
""") 
