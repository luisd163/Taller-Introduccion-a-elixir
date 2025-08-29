defmodule EntradaDatos do
  def main do
    nombre_usuario = "Ingrese el nombre de usuario: "
    |> Util.ingresar(:texto)

    temperatura_celsius = "Ingrese la temperatura en grados Celsius: "
    |> Util.ingresar(:real)

    temperatura_fahrenheit = convertir_a_fahrenheit(temperatura_celsius)

    temperatura_kelvin = convertir_a_kelvin(temperatura_celsius)

    generar_mensaje(temperatura_fahrenheit, temperatura_kelvin, nombre_usuario)
    |> Util.mostrar_mensaje()

  end

  defp convertir_a_fahrenheit(temperatura_celsius) do
    (temperatura_celsius * 9 / 5) + 32
  end

  defp convertir_a_kelvin(temperatura_celsius) do
    temperatura_celsius + 273.15
  end

  defp generar_mensaje(fahrenheit, kelvin, nombre_usuario) do
    "#{nombre_usuario}, la temperatura es \n
    - #{fahrenheit} °F \n
    - #{kelvin} K"
  end
end

EntradaDatos.main()
