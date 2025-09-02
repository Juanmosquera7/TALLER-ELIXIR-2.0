defmodule InventarioLibreria do
  @moduledoc """
  Módulo para el control de inventario de una librería.
  """

  
  def calcular_valor_total(cantidad, precio_unitario) do
    cantidad * precio_unitario
  end

 
  def formatear_precio(precio) do
    precio
    |> :erlang.float_to_binary(decimals: 0)
    |> String.replace(~r/(\d)(?=(\d{3})+(?!\d))/, "\\1,")
  end
end 
