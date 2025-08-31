# Definimos un módulo llamado Salario
defmodule Salario do
  # Función principal que ejecuta el flujo del programa
  def main do
    # Solicita el nombre del empleado (entrada de texto)
    nombre =
      "Ingresa el nombre del empleado: "
      |> Util.ingresar(:texto)

    # Solicita el salario base del empleado (entrada numérica real)
    salario =
      "Ingresa el salario del empleado: "
      |> Util.ingresar(:real)

    # Solicita la cantidad de horas extra trabajadas (entrada numérica entera)
    horas_extra =
      "Ingresa las horas extra trabajadas: "
      |> Util.ingresar(:entero)

    # Se asume que el salario corresponde a 160 horas de trabajo al mes
    valor_hora = salario / 160

    # El pago de horas extra se calcula como:
    # valor de la hora normal * cantidad de horas extra * 1.5 (recargo por hora extra)
    pago_extra = valor_hora * horas_extra * 1.5

    # El salario final corresponde al salario base más el pago de horas extra
    salario_final = salario + pago_extra

    # Construimos el mensaje a mostrar con el salario final calculado
    mensaje = "El salario final de #{nombre} es: #{salario_final}"

    # Mostramos el mensaje usando la función definida en Util
    mensaje |> Util.mostrar_mensaje()
  end
end

# Llamamos a la función principal para iniciar la ejecución del programa
Salario.main()
