# Definimos el módulo Peaje
defmodule Peaje do

  # Función principal del programa
  def main do
    # Solicita la placa del vehículo (entrada de texto)
    placa =
      "Ingrese la placa del vehiculo"
      |> Util.ingresar(:texto)

    # Solicita el tipo de vehículo (texto: Carro, Moto o Camion)
    tipo =
      "Ingrese el tipo de vehiculo ( Carro, Moto, Camión)"
      |> Util.ingresar(:vehiculo)

    # Solicita el peso del vehículo en toneladas (entrada numérica real)
    peso =
      "Ingrese el peso del vehiculo en toneladas"
      |> Util.ingresar(:real)

    # Calcula la tarifa correspondiente según el tipo y peso del vehículo
    tarifa = Util.asignar_tarifa(tipo, peso)

    # Agrupa la información del vehículo en una tupla {placa, tipo, tarifa}
    resultado = {placa, tipo, tarifa}

    # Muestra los datos del vehículo en pantalla en formato de mensaje
    Util.mostrar_mensaje("Datos del vehículo: #{inspect(resultado)}")

    # Imprime en la consola los datos del vehículo con una etiqueta
    IO.inspect(resultado, label: "Datos del vehículo")
  end
end

# Ejecuta la función principal al correr el programa
Peaje.main()
