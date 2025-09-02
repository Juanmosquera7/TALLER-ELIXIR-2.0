 defmodule ConsumoCombustible do
  @moduledoc """
  Módulo para calcular el rendimiento de un vehículo en km/L.
  """

  
  def calcular_rendimiento(distancia, litros) do
    distancia / litros
  end

  
  def formatear(valor) do
    :erlang.float_to_binary(valor, decimals: 2)
  end
end

