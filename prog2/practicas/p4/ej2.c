/*
Práctica 4

Ejercicio 2. Escribí una función maximo que reciba dos números enteros y devuelva el mayor
de los dos. Usala desde main para pedirle dos números al usuario e imprimir cuál es el mayor.
*/

#include <stdio.h>

int maximo(int a, int b)
// Retorna el mayor de dos números enteros.
{
    if (a >= b)
    {
        return a;
    }
    else
    {
        return b;
    }
}

int main(void)
{
    int a, b;

    // Le pedimos al usuario que ingrese los números.
    printf("Ingrese el primer número entero: ");
    scanf("%d", &a);
    printf("Ingrese el segundo número entero: ");
    scanf("%d", &b);

    // Calculamos el máximo y lo imprimos en pantall.a
    printf("El máximo es: %d\n", maximo(a, b));

    return 0;
}