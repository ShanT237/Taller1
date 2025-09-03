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

  def ingresar(mensaje, tipo) when tipo not in [:texto, :entero, :real, :vehiculo] do
    raise ArgumentError, "Tipo de dato no soportado. Use :texto, :entero, :real o :vehiculo."
  end

  @doc """
  Solicita al usuario que ingrese un texto.
  ## Parámetros
  - mensaje: El mensaje a mostrar como prompt.
  - :texto: Indica que se espera un texto.
  ## Ejemplo
  Util.ingresar("Ingrese su nombre", :texto)
  """
  def ingresar(mensaje, :texto) do
    case System.cmd("java", ["-cp", ".", "Mensaje", "input", mensaje]) do
      {output, 0} ->
        String.trim(output)
      {_error, _code} ->
        nil
    end
  end

  @doc """
  Solicita al usuario que ingrese un número entero. Si la entrada no es válida,
  muestra un error y vuelve a solicitar la entrada.
  ## Parámetros
  - mensaje: El mensaje a mostrar como prompt.
  - :entero: Indica que se espera un entero.
  ## Ejemplo
  Util.ingresar("Ingrese su edad", :entero)
  """
  def ingresar(mensaje, :entero) do
    case System.cmd("java", ["-cp", ".", "Mensaje", "input", mensaje]) do
      {output, 0} ->
        output
        |> String.trim()
        |> Integer.parse()
        |> case do
          {int, ""} -> int
          _ ->
            mostrar_error("Error, se espera un número entero.")
            ingresar(mensaje, :entero)
        end
      {_error, _code} ->
        mostrar_error("Error al ingresar el entero.")
        ingresar(mensaje, :entero)
    end
  end

  @doc """
  Solicita al usuario que ingrese un número real mostrando el `mensaje` dado.
  Valida la entrada y repite hasta que sea válida.
  """
  def ingresar(mensaje, :real) do
    case System.cmd("java", ["-cp", ".", "Mensaje", "input", mensaje]) do
      {output, 0} ->
        trimmed_output = String.trim(output)

        case Float.parse(trimmed_output) do
          {float, ""} ->
            float
          _ ->
            case Integer.parse(trimmed_output) do
              {int, ""} ->
                int * 1.0
              _ ->
                mostrar_error("Error, se espera un número real.")
                ingresar(mensaje, :real)
            end
        end
      {_error, _code} ->
        mostrar_error("Error al ingresar el número real.")
        ingresar(mensaje, :real)
    end
  end

  @doc """
  Solicita al usuario que ingrese un tipo de vehículo válido.
  Acepta: MOTO, CARRO, CAMION (con o sin tilde, mayúsculas o minúsculas).
  ## Parámetros
  - mensaje: El mensaje a mostrar como prompt.
  - :vehiculo: Indica que se espera un tipo de vehículo.
  ## Ejemplo
  Util.ingresar("Ingrese el tipo de vehículo", :vehiculo)
  """
  def ingresar(mensaje, :vehiculo) do
    case System.cmd("java", ["-cp", ".", "Mensaje", "input", mensaje]) do
      {output, 0} ->
        vehiculo_input = String.trim(output)
        vehiculo_normalizado = normalizar_vehiculo(vehiculo_input)

        case vehiculo_normalizado do
          :vehiculo_valido ->
            # Retornamos la versión estandarizada
            case String.downcase(vehiculo_input) do
              input when input in ["moto"] -> "Moto"
              input when input in ["carro"] -> "Carro"
              input when input in ["camion", "camión"] -> "Camion"
            end
          :vehiculo_invalido ->
            mostrar_error("Error, ingrese un tipo de vehículo válido: Moto, Carro, Camion (con o sin tilde).")
            ingresar(mensaje, :vehiculo)
        end
      {_error, _code} ->
        mostrar_error("Error al ingresar el tipo de vehículo.")
        ingresar(mensaje, :vehiculo)
    end
  end

  @doc """
  Normaliza y valida un tipo de vehículo ingresado.
  Acepta variantes con y sin tilde, mayúsculas y minúsculas.
  """
  defp normalizar_vehiculo(vehiculo) do
    vehiculo_lower = String.downcase(String.trim(vehiculo))

    vehiculos_validos = [
      "moto",
      "carro",
      "camion",
      "camión"
    ]

    if vehiculo_lower in vehiculos_validos do
      :vehiculo_valido
    else
      :vehiculo_invalido
    end
  end

  @doc """
  Asigna tarifa según el tipo de vehículo y peso.
  """
  def asignar_tarifa(tipo, peso \\ 0) do
    cond do
      tipo == "Carro" -> 10_000
      tipo == "Moto" -> 5_000
      tipo == "Camion" -> 20_000 + (peso * 2_000)
      true -> 0  # Caso por defecto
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
