defmodule ConversionTemperatura do
  @moduledoc """
  Módulo para convertir temperaturas entre Celsius, Fahrenheit y Kelvin.
  """

  
  def celsius_a_fahrenheit(celsius) do
    (celsius * 9 / 5) + 32
  end

  
  def celsius_a_kelvin(celsius) do
    celsius + 273.15
  end

  
  def formatear_temperatura(valor) do
    :erlang.float_to_binary(valor, decimals: 1)
  end
end