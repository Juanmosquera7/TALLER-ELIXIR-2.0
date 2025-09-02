defmodule UtilTest do
  def show_message(type, message) do
    case type do
      :error -> IO.puts("Error: #{message}")
      :info -> IO.puts("Info: #{message}")
      _ -> IO.puts(message)
    end
  end

  def input(message, :string) do
    message
    |> IO.gets()
    |> String.trim()
  end

  def input(message, :integer) do
    try do
      message
      |> input(:string)
      |> String.to_integer()
    rescue
      ArgumentError ->
        show_message(:error, "Input is not a valid integer.")
        input(message, :integer)
    end
  end

  def input(message, :float) do
    try do
      message
      |> input(:string)
      |> String.to_float()
    rescue
      ArgumentError ->
        show_message(:error, "Input is not a valid float.")
        input(message, :float)
    end
  end
end