defmodule EntradaDatos do
  def main do
    titulo_libro = "Ingrese el titulo del libro: "
    |> Util.ingresar(:texto)

    unidades = "Ingrese la cantidad de unidades disponibles: "
    |> Util.ingresar(:entero)

    precio_unitario = "Ingrese el precio unitario: "
    |> Util.ingresar(:real)

    valor_total = calcular_valor_inventario(unidades, precio_unitario)

    {titulo_libro, unidades, valor_total}
    |> generar_mensaje()
    |> Util.mostrar_mensaje()

  end

  defp calcular_valor_inventario(unidades, precio_unitario) do
    unidades * precio_unitario
  end

  defp generar_mensaje({titulo_libro, unidades, valor_total}) do
    "El libro \"#{titulo_libro}\" tiene #{unidades} unidades en inventario y un valor total de #{valor_total}."
  end
end

EntradaDatos.main()
