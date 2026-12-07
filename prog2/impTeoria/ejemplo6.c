/*
Si escribimos 7, apretamos Enter y escribimos x, el programa ni siquiera espera a que tecleemos
la x: imprime que leyó el carácter de código 10. Ese 10 es el Enter que apretamos después del
7.

Lo que pasa es que el scanf con %d lee el número y se detiene ahí, dejando el Enter sin leer.
Cuando llega el scanf con %c, se encuentra con ese Enter esperando y lo toma como el carácter
pedido, porque %c lee cualquier carácter, incluidos los espacios y los saltos de línea.

La solución es escribir un espacio adelante del comodín:
scanf (" %c", & c ) ;

Ese espacio le indica a scanf que antes de leer descarte todos los espacios, tabulaciones y saltos
de línea que encuentre. Con ese cambio el programa espera la x y avisa que leyó el carácter de
código 120. De ac´a en adelante vamos a escribir siempre " %c" con el espacio.
*/

#include <stdio.h>

int main ( void )
{
    int n;
    char c;

    printf ("Numero:");
    scanf ("%d", &n);
    
    printf ("Caracter:");
    scanf ("%c", &c);
    printf ("Lei %d y el caracter de codigo %d\n", n, c);
    
    return 0;
}