/*
Práctica 4.

Ejercicio 13. Escribí una función esDivisor que reciba dos números enteros y devuelva 1
si el primero es divisor del segundo y 0 en caso contrario. Luego, modificá esPrimo para que
utilice esta nueva función. De esta manera, el programa deberá quedar organizado de forma
que main invoque esPrimo, y que esPrimo invoque esDivisor (cuantas veces lo necesite).
*/

#include <stdio.h>
#include <math.h>

/* Dados dos números enteros, determina si el primero divide al segundo.*/
int esDivisor(int n, int m);

/* Determina si un número entero positivo es primo */
int esPrimo(int n);

int main(void)
{
    int n;
    printf("Ingrese un número entero positivo: ");
    scanf("%d", &n);
    
    if (esPrimo(n))
    {
        printf("Es primo.\n");
    } else
    {
        printf("No es primo.\n");
    }

    return 0;
}

/* Determina si un número entero positivo es primo. 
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
        if (esDivisor(div, n))
        {
            cond = 0;
        }

        div++;
    }

    return cond;

}

/* Dados dos números enteros, determina si el primero divide al segundo. 
Retorna 1 si esto es verdadero y 0 en caso contrario. */
int esDivisor(int n, int m)
{
    if (m % n == 0)
    {
        return 1;
    } else
    {
        return 0;
    }
}