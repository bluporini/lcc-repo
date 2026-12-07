/*
Práctica 3.

Ejercicio 14. Escribí un programa que le pida al usuario un número entero entre 1 y 10
(ambos incluidos), avisándole con un mensaje y volviendo a pedírselo mientras ingrese
un valor fuera de ese rango.
*/

#include <stdio.h>

int main(void)
{
    // Pedimos al usuario que ingrese un número entre 1 y 10 (inclusive). En caso
    // contrario, vuelve a pedir que lo ingrese.
    int n;
    do
    {
        printf("Ingrese un número entre entre 0 y 10 (inclusive): ");
        scanf("%d", &n);
    } while ((n < 0) || (n > 10));

    printf("El valor ingresado es %d\n", n);

    return 0;
}