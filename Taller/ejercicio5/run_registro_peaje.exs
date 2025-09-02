Code.require_file("registro_peaje.ex", __DIR__)
Code.require_file("../util-try.exs", __DIR__)

# Pedir datos al usuario usando las funciones de UtilTest
placa = UtilTest.input("Ingrese la placa del vehículo: ", :string)
tipo = UtilTest.input("Ingrese el tipo de vehículo: ", :string)
peso = UtilTest.input("Ingrese el peso del vehículo (toneladas): ", :float)

# Registrar el vehículo y obtener la tupla {placa, tipo, tarifa_final}
{placa_resultado, tipo_resultado, tarifa_final} = RegistroPeaje.registrar_vehiculo(placa, tipo, peso)

# Mostrar resultado
UtilTest.show_message(:info, """
Vehículo #{placa_resultado} (#{tipo_resultado}) debe pagar $#{RegistroPeaje.formatear_tarifa(tarifa_final)}.
""") 
