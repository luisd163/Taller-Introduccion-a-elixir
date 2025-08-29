defmodule EntradaDatos do
  def main do
    nombre_cliente = "Ingrese el nombre del cliente: "
    |> Util.ingresar(:texto)

    peso_paquete = "Ingrese el peso del paquete en kg: "
    |> Util.ingresar(:entero)

    tipo_envio = "Ingrese el tipo de envio (Economico, Express, Internacional): "
    |> Util.ingresar(:texto)
    |> String.downcase()

    costo_total = calcular_tarifa(tipo_envio, peso_paquete)

    {nombre_cliente, peso_paquete, tipo_envio, costo_total}
    |> generar_mensaje()
    |> Util.mostrar_mensaje()

  end

  defp generar_mensaje({nombre_cliente, peso_paquete, tipo_envio, costo_total}) do
    "Señor/a #{nombre_cliente}, su paquete con peso de #{peso_paquete} kg y con envio de tipo #{tipo_envio}, tiene una tarifa para el envio de su paquete es de #{costo_total}"
  end

  defp calcular_tarifa(tipo_envio, peso) do
    case tipo_envio do
      "economico" -> calcular_tarifa_economico(peso)
      "express" -> calcular_tarifa_express(peso)
      "internacional" -> calcular_tarifa_internacional(peso)
    end
  end

  defp calcular_tarifa_economico(peso) do
    5000 * peso
  end

  defp calcular_tarifa_express(peso) do
    8000 * peso
  end

  defp calcular_tarifa_internacional(peso) do
    cond do
      peso <= 5 -> 15000 * peso
      peso > 5 -> 12000 * peso
    end
  end
end

EntradaDatos.main()
