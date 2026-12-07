/*
Práctica 2.

Ejercicio 10. Escribí un programa que lea por teclado un número entero
entre 1 y 7 e imprima el nombre del día de la semana correspondiente (1
para Lunes, 2 para Martes, y así sucesivamente). Si el número ingresado
no está en ese rango, imprimí el mensaje "Número inválido".
*/

#include <stdio.h>

int main(void)
{
    int dia;
    printf("Ingrese un número entero entre 1 y 7: ");
    scanf("d", &dia);

    if (dia == 1)
    {
        printf("Lunes");
    }
    else if (dia == 2)
    {
        printf("Martes");
    }
    else if (dia == 3)
    {
        printf("Miércoles");
    }
    else if (dia == 4)
    {
        printf("Jueves");
    }
    else if (dia == 5)
    {
        printf("Viernes");
    }
    else if (dia == 6)
    {
        printf("Sábado");
    }
    else if (dia == 7)
    {
        printf("Domingo");
    }
    else
    {
        printf("Número inválido");
    }

    return 0;
}