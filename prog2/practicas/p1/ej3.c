/*
Práctica 1

Ejercicio 3. Escribir un programa que produzca la siguiente salida por pantalla:

El monstruo de la laguna,
empieza a mover la panza.
Para un lado y para el otro,
parece una calabaza.

a) Resolvé utlizando una sentencia por cada línea del texto
b) Resolvé usando una sola llamada a printf
*/

#include <stdio.h>

int main(void)
{
    printf("%s", "Resolución del apartado a):\n");
    printf("%s", "El monstruo de la laguna\n");
    printf("%s", "empieza a mover la panza.\n");
    printf("%s", "Para un lado y para el otro,\n");
    printf("%s", "parece una calabaza.\n");
    printf("%s", "\nResolución del apartado b):\n");
    printf("%s", "El monstruo de la laguna,\nempieza a mover la panza.\nPara un lado y para el otro,\nparece una calabaza.\n");

    return 0;
}