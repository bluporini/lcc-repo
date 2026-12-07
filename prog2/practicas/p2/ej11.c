/*
Práctica 2.

Ejercicio 11. Escribí un programa que lea por teclado una nota numérica entre
0 y 10, y la convierta a una nota conceptual de acuerdo a la siguiente tabla:

9 o 10 Excelente
7 u 8 Muy bueno
5 o 6 Bueno
0 a 4 Insuficiente
*/

#include <stdio.h>

int main(void)
{
    float nota;
    printf("Ingrese una nota entre 0 y 10: ");
    scanf("%f", nota);

    if (nota <= 6)
    {
        if (nota >= 0 && nota <= 4)
        {
            printf("Insuficiente");
        }
        else
        {
            printf("Bueno");
        }
    }
    else
    {
        if (nota <= 8)
        {
            printf("Muy bueno");
        }
        else if (nota <= 10)
        {
            printf("Excelente");
        }
    }
    return 0;
}