/*
Práctica 1

Ejercicio 1. ¿Se pueden declarar varias variables del mismo tipo en una sola sentencia?
¿Y darles distintos valores iniciales a cada una de ellas?
*/

// Se pueden declarar varias variables en una misma sentencia

#include <stdio.h>

int main(void)
{
    int m = 1, n = 2;
    printf("%d - %d\n", m, n);

    return 0;
}