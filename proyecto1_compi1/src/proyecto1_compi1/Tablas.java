
package proyecto1_compi1;

import java.awt.Desktop;
import java.io.File;
import java.io.FileWriter;
import java.io.PrintWriter;
import java.util.ArrayList;


public class Tablas {
    
public static ArrayList<Tokens> tokens = new ArrayList<>();
    public static ArrayList<Tokens> errores = new ArrayList<>();
    public static void generarHTML_Tokens() {
        int contador = 1;
        try {
            File archivoHTML = new File("tokens.html");
            FileWriter fileWriter = new FileWriter(archivoHTML);
            try (PrintWriter printWriter = new PrintWriter(fileWriter)) {
                printWriter.println("<!DOCTYPE html>");
                printWriter.println("<html>");
                printWriter.println("<head><title>Tokens Reconocidos</title>");
                // Agregar algo de CSS para centrar la tabla y dar más ancho a la columna #
                printWriter.println("<style>");
                printWriter.println("body { display: flex; justify-content: center; align-items: center; flex-direction: column; }");
                printWriter.println("table { width: 50%; border-collapse: collapse; }");
                printWriter.println("th, td { padding: 8px; text-align: left; }");
                printWriter.println("th#numero { width: 10%; }"); 
                printWriter.println("</style>");
                printWriter.println("</head>");
                printWriter.println("<body>");
                printWriter.println("<h1>Tokens</h1>");
                printWriter.println("<table border=\"1\">");
                printWriter.println("<tr><th id=\"numero\">#</th><th>Lexema</th><th>Tipo</th><th>Línea</th><th>Columna</th></tr>");
                for (Tokens token : tokens) {
                    printWriter.println("<tr><td>" + contador + "</td><td>" + token.getValor() + "</td><td>" +
                            token.getTipo() + "</td><td>" + token.getLinea() + "</td><td>" + token.getColumna() + "</td></tr>");
                    contador++;
                }
                printWriter.println("</table>");
                printWriter.println("</body>");
                printWriter.println("</html>");
            }

            // Abrir el archivo HTML en el navegador predeterminado
            if (Desktop.isDesktopSupported()) {
                Desktop desktop = Desktop.getDesktop();
                if (archivoHTML.exists()) {
                    desktop.open(archivoHTML);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        tokens.clear();
    }
    
     public static void generarHTML_Errores() {
        int contador = 1;
        try {
            File archivoHTML = new File("errores.html");
            FileWriter fileWriter = new FileWriter(archivoHTML);
            try (PrintWriter printWriter = new PrintWriter(fileWriter)) {
                printWriter.println("<!DOCTYPE html>");
                printWriter.println("<html>");
                printWriter.println("<head><title>Errores Reconocidos</title>");
                // Agregar algo de CSS para centrar la tabla y dar más ancho a la columna #
                printWriter.println("<style>");
                printWriter.println("body { display: flex; justify-content: center; align-items: center; flex-direction: column; }");
                printWriter.println("table { width: 50%; border-collapse: collapse; }");
                printWriter.println("th, td { padding: 8px; text-align: left; }");
                printWriter.println("th#numero { width: 10%; }");
                printWriter.println("</style>");
                printWriter.println("</head>");
                printWriter.println("<body>");
                printWriter.println("<h1>Errores</h1>");
                printWriter.println("<table border=\"1\">");
                printWriter.println("<tr><th id=\"numero\">#</th><th>error</th><th>Tipo</th><th>Línea</th><th>Columna</th></tr>");
                for (Tokens token : errores) {
                    printWriter.println("<tr><td>" + contador + "</td><td>" + token.getValor() + "</td><td>" +
                            token.getTipo() + "</td><td>" + token.getLinea() + "</td><td>" + token.getColumna() + "</td></tr>");
                    contador++;
                }
                printWriter.println("</table>");
                printWriter.println("</body>");
                printWriter.println("</html>");
            }

            // Abrir el archivo HTML en el navegador predeterminado
            if (Desktop.isDesktopSupported()) {
                Desktop desktop = Desktop.getDesktop();
                if (archivoHTML.exists()) {
                    desktop.open(archivoHTML);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        errores.clear();
    }
    
    
    
}
