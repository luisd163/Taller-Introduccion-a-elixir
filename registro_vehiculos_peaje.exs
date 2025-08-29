defmodule EntradaDatos do
  def main do
    placa_vehiculo =
      "Ingrese la placa del vehiculo: "
      |> Util.ingresar(:texto)

    tipo_vehiculo =
      "Ingrese el tipo de vehiculo (Automovil, Moto, Camion): "
      |> Util.ingresar(:texto)
      |> String.downcase()

    peso_vehiculo =
      if tipo_vehiculo == "camion" do
          "Ingrese el peso del vehiculo (en toneladas): "
          |> Util.ingresar(:real)
      else
        0
      end

    tarifa_final = calcular_tarifa_peaje(tipo_vehiculo, peso_vehiculo)

    {placa_vehiculo, tipo_vehiculo, trunc(tarifa_final)}
    |> generar_mensaje()
    |> Util.mostrar_mensaje()
  end

  defp calcular_tarifa_peaje(tipo, peso) do
    case tipo do
      "automovil" -> 10000
      "moto" -> 5000
      "camion" -> tarifa_camion(peso)
      _ -> "Tipo de vehiculo no valido"
    end
  end

  defp tarifa_camion(peso) do
    20000 + 2000 * peso
  end

  defp generar_mensaje({placa, tipo, tarifa}) do
    "Vehiculo #{placa} (#{tipo}) debe pagar una tarifa de peaje de #{tarifa}."
  end
end

EntradaDatos.main()
