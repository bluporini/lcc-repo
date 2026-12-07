/*
Práctica 2.

Ejercicio 13. Un año es bisiesto si es divisible por 400, o bien si es divisible
por 4 pero no por 100. Escribí un programa que lea por teclado un año e imprima
si es bisiesto o no.
*/

#include <stdio.h>

int main(void)
{
    int anio;
    printf("Ingresar un año: ");
    scanf("%d", &anio);

    if (anio % 4 == 0)
    {
        printf("Es bisiesto.\n");
    }
    else
    {
        if (anio % 100 != 0)
        {
            printf("Es bisiesto.\n");
        }
        else
        {
            printf("No es bisiesto.\n");
        }
    }

    return 0;
}