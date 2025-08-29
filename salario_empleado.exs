defmodule EntradaDatos do
  def main do
    nombre_empleado =
      "Ingrese el nombre del empleado: "
      |> Util.ingresar(:texto)

    salario_base =
      "Ingrese el salario base del empleado: $ "
      |> Util.ingresar(:real)

    horas_trabajadas =
      "Ingrese el numero de horas trabajadas: "
      |> Util.ingresar(:entero)

    horas_extras =
      "Ingrese el numero de horas extra trabajadas: "
      |> Util.ingresar(:entero)

    salario_por_hora = calcular_valor_salario_por_hora(salario_base, horas_trabajadas)

    salario_horas_extras = calcular_salario_horas_extras(salario_por_hora, horas_extras)

    salario_total = calcular_salario_total(salario_base, salario_horas_extras)

    generar_mensaje(nombre_empleado, salario_total)
  end

  defp calcular_salario_total(salario_base, salario_horas_extras) do
    salario_base + salario_horas_extras
  end

  defp calcular_valor_salario_por_hora(salario_base, horas_trabajadas) do
    salario_base / horas_trabajadas
  end

  defp calcular_salario_horas_extras(salario_por_hora, horas_extras) do
    salario_por_hora * 1.5 * horas_extras
  end

  defp generar_mensaje(nombre_empleado, salario_total) do
    "El salario total de #{nombre_empleado} es de $ #{salario_total}"
    |> Util.mostrar_mensaje()
  end
end

EntradaDatos.main()
