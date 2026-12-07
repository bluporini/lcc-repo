/*
Práctica 3.

Ejercicio 11. Escribí un programa que lea por teclado un número entero n mayor que 1, y
determine si es primo o no, usando un while que pruebe los posibles divisores de n.
*/

#include <stdio.h>
#include <math.h>

// Si un número x divide a n, entonces x es menor o igual a la raiz de n.
// Vamos a definir un programa que chequee existe un número que divide a n
// entre 2 y la parte entera de raíz de n.

int main(void)
{
    // Pedimos al usuario que ingrese el valor de n.
    int n;
    printf("Ingrese un número entero: ");
    scanf("%d", &n);

    // Chequeamos si existe algún divisor entre 2 y la raíz de n.
    // Definimos una variable que guarde si este existe o no para
    // cortar el while.
    int cond = 1, x = 2;
    double m = sqrt(n);
    while (cond && (x <= m))
    {
        if (n % x == 0)
        {
            cond = 0;
        }
        x++;
    }

    // Imprimimos el resultado obtenido.
    if (cond)
    {
        printf("%d es primo.\n", n);
    }
    else
    {
        printf("%d no es primo.\n", n);
    }
}