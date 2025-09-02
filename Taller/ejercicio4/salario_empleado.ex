defmodule SalarioEmpleado do
  @moduledoc """
  Módulo para calcular el salario total de un empleado incluyendo horas extras.
  """

  # Función que calcula el valor de una hora normal
  def calcular_valor_hora_normal(salario_base) do
    # Asumiendo 8 horas por día y 30 días por mes (240 horas mensuales)
    salario_base / 240
  end

  # Función que calcula el pago por horas extras (1.5x el valor normal)
  def calcular_pago_horas_extras(salario_base, horas_extras) do
    valor_hora_normal = calcular_valor_hora_normal(salario_base)
    valor_hora_extra = valor_hora_normal * 1.5
    horas_extras * valor_hora_extra
  end

  # Función que calcula el salario total
  def calcular_salario_total(salario_base, horas_extras) do
    pago_horas_extras = calcular_pago_horas_extras(salario_base, horas_extras)
    salario_base + pago_horas_extras
  end

  # Función para formatear el salario con separadores de miles
  def formatear_salario(valor) do
    # Convertir a entero para evitar decimales
    valor_entero = trunc(valor)
    # Formatear con separadores de miles
    :erlang.integer_to_binary(valor_entero)
    |> String.reverse()
    |> String.replace(~r/(\d{3})(?=\d)/, "\\1,")
    |> String.reverse()
  end
end