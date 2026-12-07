/*
Práctica 4.

Ejercicio 18. El máximo común divisor de dos números enteros positivos se puede calcular
con el algoritmo de Euclides, que se define de forma naturalmente recursiva:

mcd(a, b) = | a si b = 0
            | mcd(b, a mod b) si b > 0

donde a mod b es el resto de dividir a por b, o sea a % b en C.

a) Escribí una función recursiva mcdRecursivo que implemente esa definición.

b) Escribí una función mcdIterativo que calcule lo mismo usando un ciclo, sin llamarse a
sí misma.

c) Escribí una función mcm, que calcule el mínimo común múltiplo de dos enteros positivos
usando la fórmula mcm(a, b) = (a * b) / mcd(a, b), reutilizando cualquiera de las dos funciones
anteriores.

d) Escribí un programa que le pida al usuario dos números enteros positivos e imprima el
máximo común divisor (calculado de las dos formas, para comprobar que coinciden) y el
mínimo común múltiplo.
*/

#include <stdio.h>

/* Función recursiva que calcula el mcd de dos números*/
int mcdRecursivo(int a, int b);

/* Función iterativa que calcula el mcd de dos números*/
int mcdIterativo(int a, int b);

/* Calcula el mcm usando la fórmula mcm(a, b) = (a * b) / mcd(a, b) */
int mcm(int a, int b);

/* Programa */
int main(void)
{
    int a, b;
    printf("Ingrese 2 números enteros separados por un espacio: ");
    scanf("%d %d", &a, &b);

    printf("El mcd de %d y %d es: %d\n", a, b, mcdRecursivo(a,b));
    printf("El mcm de %d y %d es: %d\n", a, b, mcm(a,b));

    return 0;
}

/* Función recursiva que calcula el mcd de dos números*/
int mcdRecursivo(int a, int b)
{
    if (b == 0)
    {
        return a;
    }

    return mcdRecursivo(b, a % b);
}
/* Función iterativa que calcula el mcd de dos números*/
int mcdIterativo(int a, int b)
{
    int aux;
    
    while (b!= 0)
    {
        aux = a;
        a = b;
        b = aux % b;
    }

    return a;
}

/* Calcula el mcm usando la fórmula mcm(a,b) = (a*b)/mcd(a,b) */
int mcm(int a, int b)
{
    return (a * b) / mcdRecursivo(a,b);
}

