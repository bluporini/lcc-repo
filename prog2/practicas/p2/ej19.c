/*
Práctica 2

Ejercicio 19. Escribí un programa que lea por teclado un número real y,
usando el operador ternario, guarde en una variable su  valor absoluto.
Imprimí el resultado.
*/

#include <stdio.h>

int main(void)
{
    //

    float x;
    printf("Ingrese un número real: ");
    scanf("%f", &x);

    printf("El valor absoluto de %.2f es %.2f.\n", x, (x >= 0) ? x : -x);

    return 0;
}