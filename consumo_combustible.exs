defmodule EntradaDatos do
  def main do

    nombre_conductor = "Ingrese el nombre del conductor del vehiculo: "
    |> Util.ingresar(:texto)

    km = "Ingrese la distancia recorrida(km): "
    |> Util.ingresar(:entero)

    litros = "Ingrese la cantidad de combustible consumido(litros): "
    |> Util.ingresar(:real)

    rendimiento = calcular_rendimiento_vehiculo(km, litros)

    generar_mensaje(rendimiento, nombre_conductor)
    |> Util.mostrar_mensaje()
  end

  defp calcular_rendimiento_vehiculo(km, litros) do
    km / litros
  end

  defp generar_mensaje(rendimiento, nombre_conductor) do
    "El rendimiento del vehiculo conducido por #{nombre_conductor} es de #{Float.round(rendimiento, 2)} km/litro"
  end
end

EntradaDatos.main()
