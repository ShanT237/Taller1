# Definimos el módulo Combustible
defmodule Combustible do
  # Función principal del programa
  def main do
    # Solicita el nombre del usuario (entrada de texto)
    nombre =
      "Ingrese su nombre: "
      |> Util.ingresar(:texto)

    # Solicita la distancia recorrida en kilómetros (entrada numérica real)
    distancia =
      "Ingrese la distancia recorrida en kilómetros: "
      |> Util.ingresar(:real)

    # Solicita la cantidad de combustible consumido en litros (entrada numérica real)
    litros =
      "Ingrese la cantidad de combustible consumido litros: "
      |> Util.ingresar(:real)

    # Calcula el rendimiento como la razón entre distancia recorrida y litros consumidos
    rendimiento = distancia / litros

    # Redondea el resultado a dos decimales y construye el mensaje de salida
    mensaje = "#{nombre}, su rendimiento de combustible es #{Float.round(rendimiento, 2)} km/l"

    # Muestra el mensaje en pantalla usando la utilidad definida
    Util.mostrar_mensaje(mensaje)
  end
end

# Ejecuta la función principal al correr el programa
Combustible.main()
