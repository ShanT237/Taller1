# Definimos el módulo Inventario
defmodule Inventario do
  # Función principal del programa
  def main do
    # Solicita el título del libro (entrada de texto)
    titulo =
      "Ingrese el titulo del libro"
      |> Util.ingresar(:texto)

    # Solicita el número de unidades disponibles (entrada entera)
    unidades_disponibles =
      "Ingrese las unidades disponibles"
      |> Util.ingresar(:entero)

    # Solicita el precio del libro (entrada real)
    precio =
      "Ingrese el precio del libro"
      |> Util.ingresar(:real)

    # Calcula el valor total del inventario de ese libro
    valor_total = unidades_disponibles * precio

    # Construye un mensaje con toda la información recopilada y calculada
    mensaje = """
    El libro #{titulo} tiene un precio de $#{precio}
    y hay #{unidades_disponibles} unidades disponibles.
    El valor total del inventario de este libro es $#{valor_total}
    """

    # Muestra el mensaje en pantalla utilizando la función auxiliar definida en Util
    Util.mostrar_mensaje(mensaje)
  end
end

# Ejecuta la función principal al correr el programa
Inventario.main()
