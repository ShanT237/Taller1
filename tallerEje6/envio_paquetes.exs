defmodule EnvioPaquetes do
  @moduledoc """
  Módulo principal para la gestión de envío de paquetes.

  Solicita al usuario los datos del cliente, peso y tipo de paquete,
  calcula la tarifa y muestra el resultado.
  """

  @doc """
  Función principal del programa.

  - Solicita el nombre del cliente.
  - Solicita el peso del paquete.
  - Solicita el tipo de paquete.
  - Calcula la tarifa según los datos ingresados.
  - Muestra el resultado al usuario.
  - Imprime la tupla resultado en consola.

  ## Ejemplo
      EnvioPaquetes.main()
  """
  def main do
    nombre = "Ingrese el nombre del cliente: "
    |> Util.ingresar(:texto)

    peso = "Ingrese el peso del paquete (kg): "
    |> Util.ingresar(:real)

    tipo = "Ingrese el tipo de paquete (Economico, Express, Internacional): "
    |> Util.ingresar(:tipo)


    tarifa = Util.calcular_tarifa(peso, tipo)

    {nombre, peso, tipo, tarifa}

    mensaje = "#{nombre}, #{peso}kg, #{tipo}, Tarifa: $#{tarifa}"
    |> Util.mostrar_mensaje()


    resultado = {nombre, peso, tipo, tarifa}
    IO.puts(inspect(resultado))



  end
end

EnvioPaquetes.main()
