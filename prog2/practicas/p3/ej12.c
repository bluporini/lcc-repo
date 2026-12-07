/*
Práctica 3.

Ejercicio 12. Repasá tu solución al Ejercicio 8 (pedir un número entero positivo, usando
while) y reescribila usando do-while. Compará ambas versiones: ¿cuál te resultó más simple
de escribir?
*/

#include <stdio.h>

int main(void)
{
    // Pedimos al usuario que ingrese un número. En caso de ingresar un número no positivo,
    // vuelve a pedir que ingrese el número.
    int n;
    do
    {
        printf("Ingrese un número entero positivo: ");
        scanf("%d", &n);
    } while (n <= 0);

    printf("El número ingresado es %d\n", n);

    return 0;
}