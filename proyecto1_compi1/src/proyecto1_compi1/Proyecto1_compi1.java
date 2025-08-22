
package proyecto1_compi1;

import analizador.Parser;
import java.io.StringReader;
import static proyecto1_compi1.Tablas.generarHTML_Errores;
import static proyecto1_compi1.Tablas.generarHTML_Tokens;



public class Proyecto1_compi1 {
    
    public static String salida;


    public static void main(String[] args) {
        
        String entrada = """
                    <AFD Nombre="AFD_1">
                        N = {S, A, B, C}; // Estados
                        T = {0, 1}; // Alfabeto
                        I = {S}; // Estado Inicial
                        A = {B, C}; // Estados de Aceptación
                        Transiciones:
                        S -> 1, A | 0, B ;
                        A -> 1, A | 0, B ;
                        B -> 0, C | 1, A ;
                        C -> 1, A;
                    </AFD>
                        /*
                        El autómata se llama AFD_1.
                        Tiene cuatro estados (S, A, B, C).
                        El alfabeto incluye los símbolos 0 y 1.
                        El estado inicial es S.
                        Los estados de aceptación son B y C.
                        Se definen las transiciones para cada estado y símbolo.
                        */
                         
                    <AP Nombre="AP_1">
                            N = {I, A, B, C, F}; // Estados
                            T = {a, b}; // Alfabeto
                            P = {a, b, #}; // Símbolos de Pila
                            M = {I}; // Estado Inicial
                            A = {F}; // Estados de Aceptación
                            Transiciones:
                            I ($) -> ($), A : (#) ;
                            A (a) -> ($), B : (a) ;
                            B (a) -> ($), B : (a) | (b) -> (a), C : ($) ;
                            C (b) -> (a), C : ($) | ($) -> (#), F : ($) ;
                        </AP>
                        /*
                        El autómata de pila se llama AP_1
                        Tiene cinco estados (I, A, B, C, F)
                        El alfabeto incluye los símbolos a y b.
                        La pila utiliza los símbolos a, b y # como base.
                        El estado inicial es I
                        El estado de aceptación es F.
                        Se incluyen transacciones vacías con $
                        */
                                            
 
           
                    """;
                    
                    boolean flag = false;
                    // para iniciar flex y cup solo poner " ! " antes de flag
                    if(flag){
                        analizadores("src/analizador/", "Lexer.jflex", "Parser.cup");
                    }
                    else{
                            analizar(entrada);
                            generarHTML_Tokens();
                            generarHTML_Errores();
                    }
    
    // Generar Analizadores
    //analizadores("src/analizador/", "Lexer.jflex", "Parser.cup");
    // Analizar
    //analizar(entrada);
    //generarHTML_Tokens();
    //generarHTML_Errores();
        
    }
    
    public static void analizadores(String ruta, String jflexFile, String cupFile){
        try {
            String opcionesJflex[] =  {ruta+jflexFile,"-d",ruta};
            jflex.Main.generate(opcionesJflex);

            String opcionesCup[] =  {"-destdir", ruta,"-parser","Parser",ruta+cupFile};
            java_cup.Main.main(opcionesCup);
            
        } catch (Exception e) {
            System.out.println("No se ha podido generar los analizadores");
            System.out.println(e);
        }
    }
    
    // Realizar Analisis
    public static void analizar (String entrada){
        try {
            analizador.Lexer lexer = new analizador.Lexer(new StringReader(entrada)); 
            analizador.Parser parser = new Parser(lexer);
            parser.parse();
        } catch (Exception e) {
            System.out.println("Error fatal en compilación de entrada.");
            System.out.println(e);
        } 
    } 
    

}
