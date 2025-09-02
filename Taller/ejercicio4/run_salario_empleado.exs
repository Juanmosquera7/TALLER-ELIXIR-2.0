Code.require_file("salario_empleado.ex", __DIR__)
Code.require_file("../util-try.exs", __DIR__)

# Pedir datos al usuario usando las funciones de UtilTest
nombre = UtilTest.input("Ingrese el nombre del empleado: ", :string)
salario_base = UtilTest.input("Ingrese el salario base: ", :float)
horas_extras = UtilTest.input("Ingrese las horas extras trabajadas: ", :integer)

# Calcular el salario total
salario_total = SalarioEmpleado.calcular_salario_total(salario_base, horas_extras)

# Mostrar resultado
UtilTest.show_message(:info, """
El salario total de #{nombre} es de $#{SalarioEmpleado.formatear_salario(salario_total)}.
""")