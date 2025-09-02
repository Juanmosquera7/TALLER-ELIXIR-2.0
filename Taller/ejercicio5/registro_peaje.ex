defmodule RegistroPeaje do
  @moduledoc """
  Módulo para calcular tarifas de peaje según el tipo y peso del vehículo.
  """

  # Función que calcula la tarifa base según el tipo de vehículo
  def calcular_tarifa_base("Carro"), do: 10_000
  def calcular_tarifa_base("carro"), do: 10_000
  def calcular_tarifa_base("Moto"), do: 5_000
  def calcular_tarifa_base("moto"), do: 5_000
  def calcular_tarifa_base("Camión"), do: 20_000
  def calcular_tarifa_base("Camion"), do: 20_000
  def calcular_tarifa_base("camion"), do: 20_000
  def calcular_tarifa_base("camión"), do: 20_000
  def calcular_tarifa_base(_), do: 0

  # Función que calcula la tarifa adicional por peso para camiones
  def calcular_tarifa_peso("Camión", peso) when peso > 0 do
    # $2,000 por tonelada adicional
    peso * 2_000
  end
  def calcular_tarifa_peso("Camion", peso) when peso > 0 do
    # $2,000 por tonelada adicional
    peso * 2_000
  end
  def calcular_tarifa_peso("camion", peso) when peso > 0 do
    # $2,000 por tonelada adicional
    peso * 2_000
  end
  def calcular_tarifa_peso("camión", peso) when peso > 0 do
    # $2,000 por tonelada adicional
    peso * 2_000
  end
  def calcular_tarifa_peso(_, _), do: 0

  # Función que calcula la tarifa final
  def calcular_tarifa_final(tipo, peso) do
    tarifa_base = calcular_tarifa_base(tipo)
    tarifa_peso = calcular_tarifa_peso(tipo, peso)
    tarifa_base + tarifa_peso
  end

  # Función que registra el vehículo y retorna la tupla {placa, tipo, tarifa_final}
  def registrar_vehiculo(placa, tipo, peso) do
    tarifa_final = calcular_tarifa_final(tipo, peso)
    {placa, tipo, tarifa_final}
  end

  # Función para formatear la tarifa con separadores de miles
  def formatear_tarifa(valor) do
    valor_entero = trunc(valor)
    :erlang.integer_to_binary(valor_entero)
    |> String.reverse()
    |> String.replace(~r/(\d{3})(?=\d)/, "\\1,")
    |> String.reverse()
  end
end 
