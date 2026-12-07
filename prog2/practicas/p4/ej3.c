/*
Práctica 4

Ejercicio 3. Sin compilar todavía nada, anotá qué pensás que imprime el siguiente programa.
Después compilalo y correlo para verificar tu respuesta.
*/

#include <stdio.h>

int incrementar(int n)
{
    n = n + 1;
    return n;
}

int main(void)
{
    int a = 5;
    int b = 5;

    b = incrementar(a);
    a = incrementar(b);

    printf("a = %d, b = %d\n", a, b);

    incrementar(a);
    incrementar(b);
    printf("a = %d, b = %d\n", a, b);

    return 0;
}