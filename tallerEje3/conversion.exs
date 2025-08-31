defmodule Conversion do
  # Módulo encargado de realizar la conversión de temperaturas
  def main do
    # 1. Pedimos al usuario su nombre (entrada de tipo texto)
    nombre =
      "Ingrese su nombre: "
      |> Util.ingresar(:texto)

    # 2. Solicitamos la temperatura en Celsius (entrada de tipo real)
    temperatura_c =
      "Ingrese la temperatura en Celsius: "
      |> Util.ingresar(:real)

    # 3. Realizamos las conversiones
    temperatura_f = (temperatura_c * 9 / 5) + 32    # Fórmula de Celsius a Fahrenheit
    temperatura_k = temperatura_c + 273.15          # Fórmula de Celsius a Kelvin

    # 4. Formateamos los resultados con 1 decimal de precisión
    temperatura_f_str = :erlang.float_to_binary(temperatura_f, decimals: 1)
    temperatura_k_str = :erlang.float_to_binary(temperatura_k, decimals: 1)

    # 5. Construimos el mensaje a mostrar
    mensaje = """
    #{nombre}, la temperatura en Fahrenheit es #{temperatura_f_str}°F \
    y en Kelvin es #{temperatura_k_str}K
    """

    # 6. Mostramos el mensaje con la utilidad definida
    Util.mostrar_mensaje(mensaje)
  end
end

# Ejecutamos el programa
Conversion.main()
