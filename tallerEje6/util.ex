defmodule Util do
  @doc """
  Muestra un mensaje utilizando un script externo de Python.

  ## Parámetros
    - mensaje: El mensaje a mostrar.

  ## Ejemplo
      Util.mostrar_mensaje("Hola mundo")
  """
  def mostrar_mensaje(mensaje) do
    IO.puts(mensaje)
    System.cmd("python3", ["mostrar_mensaje.py", mensaje])
  end

  @doc """
  Llama al programa Java para solicitar entrada al usuario.

  Si el usuario cierra la ventana o cancela, retorna :cancelado.
  Si ocurre un error, retorna nil.
  Si la entrada es válida, retorna el texto ingresado.

  ## Parámetros
    - mensaje: El mensaje a mostrar como prompt.

  ## Ejemplo
      leer_entrada("Ingrese su nombre")
  """
  defp leer_entrada(mensaje) do
    case System.cmd("java", ["-cp", ".", "Entrada", "input", mensaje]) do
      {output, 0} ->
        case String.trim(output) do
          "__CANCELADO__" -> :cancelado
          other -> other
        end

      {_error, _code} -> nil
    end
  end

  @doc """
  Solicita al usuario que ingrese un dato de tipo especificado.

  ## Parámetros
    - mensaje: El mensaje a mostrar como prompt.
    - tipo: El tipo de dato (:texto, :entero, :real, :tipo).

  ## Ejemplo
      Util.ingresar("Ingrese su edad", :entero)
  """
  def ingresar(mensaje, tipo) when tipo not in [:texto, :entero, :real, :tipo] do
    raise ArgumentError,
          "Tipo de dato no soportado. Use :texto, :entero, :real o :tipo."
  end

  @doc """
  Solicita al usuario que ingrese un texto. Repite hasta que sea válido o cancelado.

  ## Parámetros
    - mensaje: El mensaje a mostrar como prompt.

  ## Ejemplo
      Util.ingresar("Ingrese su nombre", :texto)
  """
  def ingresar(mensaje, :texto) do
    case leer_entrada(mensaje) do
      :cancelado ->
        mostrar_error("Entrada cancelada por el usuario.")
        nil

      nil ->
        mostrar_error("Error al ingresar el texto.")
        ingresar(mensaje, :texto)

      "" ->
        mostrar_error("No se permite texto vacío.")
        ingresar(mensaje, :texto)

      texto ->
        texto
    end
  end

  @doc """
  Solicita al usuario que ingrese un número entero. Repite hasta que sea válido o cancelado.

  ## Parámetros
    - mensaje: El mensaje a mostrar como prompt.

  ## Ejemplo
      Util.ingresar("Ingrese su edad", :entero)
  """
  def ingresar(mensaje, :entero) do
    case leer_entrada(mensaje) do
      :cancelado ->
        mostrar_error("Entrada cancelada por el usuario.")
        nil

      nil ->
        mostrar_error("Error al ingresar el entero.")
        ingresar(mensaje, :entero)

      texto ->
        case Integer.parse(texto) do
          {int, ""} -> int
          _ ->
            mostrar_error("Error, se espera un número entero.")
            ingresar(mensaje, :entero)
        end
    end
  end

  @doc """
  Solicita al usuario que ingrese un número real. Repite hasta que sea válido o cancelado.

  ## Parámetros
    - mensaje: El mensaje a mostrar como prompt.

  ## Ejemplo
      Util.ingresar("Ingrese el peso", :real)
  """
  def ingresar(mensaje, :real) do
    case leer_entrada(mensaje) do
      :cancelado ->
        mostrar_error("Entrada cancelada por el usuario.")
        nil

      nil ->
        mostrar_error("Error al ingresar el número real.")
        ingresar(mensaje, :real)

      texto ->
        case Float.parse(texto) do
          {float, ""} -> float
          _ ->
            mostrar_error("Error, se espera un número real.")
            ingresar(mensaje, :real)
        end
    end
  end

  @doc """
  Solicita al usuario que seleccione el tipo de envío. Repite hasta que sea válido o cancelado.

  ## Parámetros
    - mensaje: El mensaje a mostrar como prompt.

  ## Ejemplo
      Util.ingresar("Seleccione tipo de envío", :tipo)
  """
  def ingresar(mensaje, :tipo) do
    case leer_entrada(mensaje) do
      :cancelado ->
        mostrar_error("Selección cancelada por el usuario.")
        nil

      tipo when tipo in ["Economico", "Express", "Internacional"] ->
        tipo

      _ ->
        mostrar_error(
          "Error, el tipo debe ser 'Economico', 'Express' o 'Internacional'."
        )

        ingresar(mensaje, :tipo)
    end
  end

  @doc """
  Calcula la tarifa según el peso y tipo de envío.

  ## Parámetros
    - peso: Peso del paquete.
    - tipo: Tipo de envío ("Economico", "Express", "Internacional").

  ## Ejemplo
      Util.calcular_tarifa(3.5, "Express")
  """
  def calcular_tarifa(peso, tipo) do
    cond do
      tipo == "Economico" -> 5.000
      tipo == "Express" -> 8.000
      tipo == "Internacional" and peso <= 5 -> 15.000
      tipo == "Internacional" -> 12.000
      true ->
        mostrar_error("Error en tipo de envío.")
        nil
    end
  end

  @doc """
  Muestra un mensaje de error en la salida estándar de error.

  ## Parámetros
    - mensaje: El mensaje de error a mostrar.

  ## Ejemplo
      Util.mostrar_error("Ocurrió un error")
  """
  def mostrar_error(mensaje) do
    IO.puts(:standard_error, mensaje)
  end
end
