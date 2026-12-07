/*
Práctica 2.

Ejercicio 17. Escribí un programa que lea por teclado un número entero e imprima si es par
o impar, usando el operador ternario dentro de una única llamada a printf (sin usar if).
*/

#include <stdio.h>
#include <math.h>

int main(void)
{
    // Determina si un número es par o impar.

    // Definimos el número
    int n;

    // Pedimos al usuario que ingrese un número entero.
    printf("Ingresá un número entero: ");
    scanf("%d", &n);

    // Chequeamos que si es par o impar e imprimos en pantalla el resultado.
    ((n % 2) == 0) ? printf("%d es par.\n", n) : printf("%d es impar.\n", n);

    return 0;
}