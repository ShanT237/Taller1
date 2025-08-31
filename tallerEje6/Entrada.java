import javax.swing.JOptionPane;

/**
 * Clase Entrada para gestionar la entrada y salida de datos mediante ventanas gráficas.
 * 
 * Permite:
 * - Solicitar al usuario un valor por medio de un cuadro de diálogo.
 * - Solicitar la selección del tipo de envío mediante botones.
 * - Mostrar mensajes simples en pantalla.
 * 
 * Uso:
 *   java Entrada input "Mensaje"
 *   java Entrada "Mensaje"
 */
public class Entrada {
    /**
     * Método principal que gestiona la interacción gráfica con el usuario.
     * 
     * Si el primer argumento es "input", solicita un valor o selección al usuario.
     * Si el mensaje contiene "tipo", muestra opciones de tipo de envío.
     * Si el usuario cancela, imprime "__CANCELADO__".
     * Si no, muestra un mensaje simple.
     *
     * @param args Argumentos de línea de comandos.
     */
    public static void main(String[] args) {
        if (args.length > 0 && args[0].equals("input")) {
            String mensaje = args.length > 1 ? args[1] : "Ingrese un valor:";

            // Si es tipo de envío, mostrar opciones en vez de input normal
            if (mensaje.toLowerCase().contains("tipo")) {
                String[] opciones = {"Economico", "Express", "Internacional"};
                int seleccion = JOptionPane.showOptionDialog(
                    null,
                    "Seleccione el tipo de envío:",
                    "Tipo de envío",
                    JOptionPane.DEFAULT_OPTION,
                    JOptionPane.INFORMATION_MESSAGE,
                    null,
                    opciones,
                    opciones[0]
                );

                if (seleccion == JOptionPane.CLOSED_OPTION) {
                    System.out.println("__CANCELADO__");
                } else {
                    System.out.println(opciones[seleccion]);
                }
            } else {
                String input = JOptionPane.showInputDialog(null, mensaje);

                if (input == null) {
                    System.out.println("__CANCELADO__");
                } else {
                    System.out.println(input);
                }
            }

        } else if (args.length > 0) {
            JOptionPane.showMessageDialog(null, args[0]);
        } else {
            JOptionPane.showMessageDialog(null, "No se proporcionó ningún mensaje");
        }
    }
}
