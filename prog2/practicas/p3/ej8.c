/*
Práctica 3.

Ejercicio 8. Escribí un programa que le pida al usuario que ingrese un
número entero positivo. Si ingresa un número que no es positivo, el programa
debe avisarle con un mensaje y volver a pedírselo, repitiendo esto hasta que
ingrese lo pedido.
*/

#include <stdio.h>

int main(void)
{
    // Definimos el número entero y le pedimos al usuario que lo ingrese.
    int n;
    printf("Ingrese un número entero positivo: ");
    scanf("%d", &n);

    // Verificamos si el número ingresado es positivo y lo imprime en pantalla.
    // En caso contrario, vuelve a pedir que ingrese el número.
    while (n < 0)
    {
        printf("El número ingresado no es positivo.\nIngrese un número entero positivo: ");
        scanf("%d", &n);
    }
    printf("El número ingresado es: %d\n", n);

    return 0;
}