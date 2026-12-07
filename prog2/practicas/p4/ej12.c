/*
Práctica 4.

Ejercicio 12. Escribí una función esPrimo que reciba un número entero mayor que 1 y
devuelva 1 si es primo y 0 si no lo es (podés reutilizar la idea del ejercicio de la Práctica 3
que probaba los divisores). Usándola desde main, escribí un programa que imprima todos los
números primos menores que 1000.

Ayuda: como esPrimo devuelve un valor que representa una condición (verdadero o falso), la
llamada se puede usar directamente como condición de un if, escribiendo if (esPrimo(i)),
sin necesidad de compararla contra nada.
*/

#include <stdio.h>
#include <math.h>

/* Determina si un número entero es primo. */
int esPrimo(int n);

int main(void)
{
    int n;
    printf("Ingrese un núnero entero positivo: ");
    scanf("%d", &n);

    if (esPrimo(n))
    {
        printf("Es primo.\n");
    } else
    {
        printf("No es primo.\n");
    }
}

/* Determina si un número entero es primo. 
Retorna 1 si es primo y 0 en caso contrario */
int esPrimo(int n)
{
    // div son los candidatos a divisores.
    // cond es 1 si n es primo. Cambia a 0 en el while si no lo es.
    // Si p es divisor de n, entonces p <= corte.
    int div = 2, cond = 1;
    double corte = sqrt(n);

    while ((div <= corte) && cond)
    {
        if (n % div == 0)
        {
            cond = 0;
        }

        div++;
    }

    return cond;

}