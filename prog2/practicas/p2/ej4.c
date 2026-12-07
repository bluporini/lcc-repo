/*
Práctica 2

Ejercicio 4. Escribí un programa que lea por teclado un número entero
e imprima si es par o impar.
*/

#include <stdio.h>

int main(void)
{
    int n;
    printf("Ingrese un valor entero: ");
    scanf("%d", &n);
    if (n % 2 == 0)
    {
        printf("El valor ingresado es par.\n");
    }
    else
    {
        printf("El valor ingresado es impar.\n");
    }

    return 0;
}