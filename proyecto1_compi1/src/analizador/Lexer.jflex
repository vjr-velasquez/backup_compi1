// ------------  Paquete e importaciones ------------
package analizador; 

import java_cup.runtime.*;
import proyecto1_compi1.Tokens;
import proyecto1_compi1.Tablas;

%%	
//-------> Directivas (No tocar)

%public 
%class Lexer
%cup
%char
%column
%line
%unicode
%ignorecase

%{ 
    public void imprimir(Object valor){
        System.out.println("Reconoci " + valor.toString());
        
    }
%} 

// ------> Expresiones Regulares 

entero = [0-9]+
decimal = [0-9]+\.[0-9]+
cadena = \"[^\"]*\"
letra = [A-Za-zÑñáéíóúÁÉÍÓÚ$#]
comentario_linea = \/\/[^\r\n]*\n
comentario_bloque = \/\*([^*]|\*+[^*/])*\*+\/


%%
// ------------  Reglas Lexicas -------------------

// Operadores y símbolos
"="                 {   imprimir(yytext());
                        proyecto1_compi1.Tablas.tokens.add(new Tokens("IGUAL" ,yycolumn , yyline , yytext()));
                        return new Symbol(sym.IGUAL, yycolumn, yyline, yytext());}
"->"                {   imprimir(yytext());
                        proyecto1_compi1.Tablas.tokens.add(new Tokens("FLECHA" ,yycolumn , yyline , yytext()));
                        return new Symbol(sym.FLECHA, yycolumn, yyline, yytext()); }
">"                 { imprimir(yytext());
                      proyecto1_compi1.Tablas.tokens.add(new Tokens("MAYOR" ,yycolumn , yyline , yytext())); 
                      return new Symbol(sym.MAYOR, yycolumn, yyline, yytext()); 
                      }
"<"                 { imprimir(yytext());
                      proyecto1_compi1.Tablas.tokens.add(new Tokens("MENOR" ,yycolumn , yyline , yytext()));
                      return new Symbol(sym.MENOR, yycolumn, yyline, yytext()); 
                      }
"/"                 { imprimir(yytext());
                      proyecto1_compi1.Tablas.tokens.add(new Tokens("INVERTIDA" ,yycolumn , yyline , yytext()));
                      return new Symbol(sym.INVERTIDA, yycolumn, yyline, yytext()); 
                      }
","                 { imprimir(yytext());
                      proyecto1_compi1.Tablas.tokens.add(new Tokens("COMA" ,yycolumn , yyline , yytext()));
                      return new Symbol(sym.COMA, yycolumn, yyline, yytext()); 
                      }

";"                 { imprimir(yytext());
                      proyecto1_compi1.Tablas.tokens.add(new Tokens("FLECHA" ,yycolumn , yyline , yytext()));
                      return new Symbol(sym.PUNTO_COMA, yycolumn, yyline, yytext()); 
                      }
"|"                 { imprimir(yytext());
                      proyecto1_compi1.Tablas.tokens.add(new Tokens("PIPE" ,yycolumn , yyline , yytext()));
                      return new Symbol(sym.PIPE, yycolumn, yyline, yytext()); 
                      }
":"                 { imprimir(yytext());
                      proyecto1_compi1.Tablas.tokens.add(new Tokens("DOS_PUNTOS" ,yycolumn , yyline , yytext()));
                      return new Symbol(sym.DOS_PUNTOS, yycolumn, yyline, yytext()); 
                      }
"("                 { imprimir(yytext());
                      proyecto1_compi1.Tablas.tokens.add(new Tokens("PAREN_IZQ" ,yycolumn , yyline , yytext()));
                      return new Symbol(sym.PAREN_IZQ, yycolumn, yyline, yytext()); 
                      }
")"                 { imprimir(yytext());
                      proyecto1_compi1.Tablas.tokens.add(new Tokens("PAREN_DER" ,yycolumn , yyline , yytext()));
                      return new Symbol(sym.PAREN_DER, yycolumn, yyline, yytext()); 
                      }
"{"                 { imprimir(yytext());
                      proyecto1_compi1.Tablas.tokens.add(new Tokens("LLAVE_IZQ" ,yycolumn , yyline , yytext()));
                      return new Symbol(sym.LLAVE_IZQ, yycolumn, yyline, yytext()); 
                      }
"}"                 { imprimir(yytext());
                      proyecto1_compi1.Tablas.tokens.add(new Tokens("LLAVE_DER" ,yycolumn , yyline , yytext()));
                      return new Symbol(sym.LLAVE_DER, yycolumn, yyline, yytext()); 
                      } 


// Etiquetas de apertura y cierre

"AFD"              {   imprimir(yytext());
                       proyecto1_compi1.Tablas.tokens.add(new Tokens("AFD" ,yycolumn , yyline , yytext()));
                       return new Symbol(sym.AFD, yycolumn, yyline, yytext()); 
                       }
"AP"               { imprimir(yytext());
                     proyecto1_compi1.Tablas.tokens.add(new Tokens("AP" ,yycolumn , yyline , yytext()));
                     return new Symbol(sym.AP, yycolumn, yyline, yytext()); 
                     }


// Palabras reservadas para componentes
"Nombre"            {   imprimir(yytext());
                        proyecto1_compi1.Tablas.tokens.add(new Tokens("NOMBRE" ,yycolumn , yyline , yytext()));
                        return new Symbol(sym.NOMBRE, yycolumn, yyline, yytext()); 
                        }

"Transiciones"      { imprimir(yytext());
                      proyecto1_compi1.Tablas.tokens.add(new Tokens("TRANSICIONES" ,yycolumn , yyline , yytext()));
                      return new Symbol(sym.TRANSICIONES, yycolumn, yyline, yytext()); 
                      }








// Funciones del lenguaje
"verAutomatas"      { imprimir(yytext());
                      proyecto1_compi1.Tablas.tokens.add(new Tokens("VER_AUTOMATAS" ,yycolumn , yyline , yytext()));
                      return new Symbol(sym.VER_AUTOMATAS, yycolumn, yyline, yytext()); 
                      }
"desc"              { imprimir(yytext());
                      proyecto1_compi1.Tablas.tokens.add(new Tokens("DESC" ,yycolumn , yyline , yytext()));
                      return new Symbol(sym.DESC, yycolumn, yyline, yytext()); 
                      }




// Literales
{entero}            { imprimir(yytext());
                      proyecto1_compi1.Tablas.tokens.add(new Tokens("ENTERO" ,yycolumn , yyline , yytext()));
                      return new Symbol(sym.ENTERO, yycolumn, yyline, yytext()); 
                      }
{decimal}           { imprimir(yytext());
                      proyecto1_compi1.Tablas.tokens.add(new Tokens("DECIMAL" ,yycolumn , yyline , yytext()));
                      return new Symbol(sym.DECIMAL, yycolumn, yyline, yytext()); 
                      }
{cadena}            { imprimir(yytext());
                      proyecto1_compi1.Tablas.tokens.add(new Tokens("CADENA" ,yycolumn , yyline , yytext()));
                      return new Symbol(sym.CADENA, yycolumn, yyline, yytext()); 
                      }
{letra}            { imprimir(yytext());
                     proyecto1_compi1.Tablas.tokens.add(new Tokens("LETRAS" ,yycolumn , yyline , yytext())); 
                     return new Symbol(sym.LETRAS, yycolumn, yyline, yytext());
                     }

// Comentarios (se ignoran)
{comentario_linea}    {imprimir(yytext());
                       proyecto1_compi1.Proyecto1_compi1.salida = yytext();
                       proyecto1_compi1.Tablas.tokens.add(new Tokens("comentario_linea" ,yycolumn , yyline , yytext()));}
{comentario_bloque}   {imprimir(yytext());
                      proyecto1_compi1.Tablas.tokens.add(new Tokens("comentario_bloque" ,yycolumn , yyline , yytext()));}



//------> Ingorados 
[ \t\r\n\f]     {/* Espacios en blanco se ignoran */}

//------> Errores Léxicos 
.           	{   proyecto1_compi1.Tablas.errores.add(new Tokens("error_lexico" ,yycolumn , yyline , yytext()));
                    System.out.println("Error Lexico: " + yytext() + " | Fila:" + yyline + " | Columna: " + yycolumn); }


