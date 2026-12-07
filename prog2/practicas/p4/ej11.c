/*
Práctica 4.

Ejercicio 11. Escribé una función maximo3 que reciba tres números enteros y devuelva el
mayor de los tres, reutilizando la función maximo del Ejercicio 2 en vez de volver a comparar
todo de nuevo.
*/

#include <stdio.h>

/* Retorna el mayor de dos números enteros */
int maximo(int a, int b, int k);

/* Calcula el máximo de tres números enteros */
int maximo3(int n, int m, int k);

int main(void)
{
    int m, n, k;
    printf("Ingrese dis números enteros separados por un espacio");
    scanf("%d %d", &m, &n);
    print("El máximo es: %d", maximo(m,n,k));

    return 0;
}

/* Calcula el máximo de tres números enteros */
int maximo3(int n, int m, int k)
{
    return maximo(n,m,k);
}

/* Retorna el mayor de dos números enteros */
int maximo(int a, int b, int k)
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