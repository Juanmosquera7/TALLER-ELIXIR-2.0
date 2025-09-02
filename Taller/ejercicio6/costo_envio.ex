defmodule CostoEnvio do
  @moduledoc """
  Módulo para calcular el costo de envío de paquetes.
  """

  # Función auxiliar para normalizar el tipo de envío
  defp normalizar_tipo_envio(tipo) do
    tipo_normalizado = String.downcase(String.trim(tipo))
    
    case tipo_normalizado do
      "1" -> "económico"
      "2" -> "express"
      "3" -> "internacional"
      "economico" -> "económico"
      "express" -> "express"
      "internacional" -> "internacional"
      _ -> tipo_normalizado
    end
  end

  # Función que calcula el costo usando if
  def calcular_costo_if(cliente, peso, tipo_envio) do
    tipo_normalizado = normalizar_tipo_envio(tipo_envio)
    
    costo_por_kg = if tipo_normalizado == "económico" do
      5000
    else
      if tipo_normalizado == "express" do
        8000
      else
        if tipo_normalizado == "internacional" do
          if peso <= 5 do
            15000
          else
            12000
          end
        else
          0
        end
      end
    end
    
    costo_total = peso * costo_por_kg
    {cliente, peso, tipo_normalizado, costo_total}
  end

  # Función que calcula el costo usando cond
  def calcular_costo_cond(cliente, peso, tipo_envio) do
    tipo_normalizado = normalizar_tipo_envio(tipo_envio)
    
    costo_por_kg = cond do
      tipo_normalizado == "económico" -> 5000
      tipo_normalizado == "express" -> 8000
      tipo_normalizado == "internacional" and peso <= 5 -> 15000
      tipo_normalizado == "internacional" and peso > 5 -> 12000
      true -> 0
    end
    
    costo_total = peso * costo_por_kg
    {cliente, peso, tipo_normalizado, costo_total}
  end

  # Función que calcula el costo usando case con pattern matching
  def calcular_costo_case(cliente, peso, tipo_envio) do
    tipo_normalizado = normalizar_tipo_envio(tipo_envio)
    
    costo_por_kg = case {tipo_normalizado, peso} do
      {"económico", _} -> 5000
      {"express", _} -> 8000
      {"internacional", peso} when peso <= 5 -> 15000
      {"internacional", peso} when peso > 5 -> 12000
      _ -> 0
    end
    
    costo_total = peso * costo_por_kg
    {cliente, peso, tipo_normalizado, costo_total}
  end

  # Función principal que usa las tres implementaciones
  def calcular_costo(cliente, peso, tipo_envio) do
    IO.puts("\n=== Cálculo con IF ===")
    resultado_if = calcular_costo_if(cliente, peso, tipo_envio)
    IO.puts("Resultado: #{inspect(resultado_if)}")
    
    IO.puts("\n=== Cálculo con COND ===")
    resultado_cond = calcular_costo_cond(cliente, peso, tipo_envio)
    IO.puts("Resultado: #{inspect(resultado_cond)}")
    
    IO.puts("\n=== Cálculo con CASE ===")
    resultado_case = calcular_costo_case(cliente, peso, tipo_envio)
    IO.puts("Resultado: #{inspect(resultado_case)}")
    
    # Retornar el resultado del case como resultado principal
    resultado_case
  end
end 
