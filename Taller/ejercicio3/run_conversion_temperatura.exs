
Code.require_file("conversion_temperatura.ex", __DIR__)
Code.require_file("../util-try.exs", __DIR__)


nombre = UtilTest.input("Ingrese su nombre: ", :string)
temperatura_celsius = UtilTest.input("Ingrese la temperatura en °C: ", :float)


temperatura_fahrenheit = ConversionTemperatura.celsius_a_fahrenheit(temperatura_celsius)
temperatura_kelvin = ConversionTemperatura.celsius_a_kelvin(temperatura_celsius)


UtilTest.show_message(:info, """
#{nombre}, la temperatura es:
- #{ConversionTemperatura.formatear_temperatura(temperatura_fahrenheit)} °F
- #{ConversionTemperatura.formatear_temperatura(temperatura_kelvin)} K
""")