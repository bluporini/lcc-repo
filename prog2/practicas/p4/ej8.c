/*
Práctica 4.

Ejercicio 8. Completá factorialMal dentro de un programa que lo pruebe, y compilalo
primero como venís haciendo hasta ahora, y después agregándole -Wall. ¿En qué caso te avisó
algo el compilador, y qué te dijo? ¿Qué imprime el programa al llamar a factorialMal con
distintos valores de n?
*/

#include <stdio.h>

int factorialMal(int n)
{
    if ( n == 0) {
        return 1;
    } else {
        return n*factorialMal(n - 1);
    }
}

int main(void)
{
    int n;
    scanf("Ingrese un número natural o el cero: %d", &n);

    int m = factorialMal(5);
    printf("El factorial de %d es %d", n, m);
    
    return 0;
}