/*
Práctica 2.

Ejercicio 7. La librería El lápiz curioso tiene una promoción para la venta
de cuadernos: cada uno cuesta $60, pero si se compran 4 cuadernos o más, el
precio baja a $54 cada uno. Escribí un programa que lea por teclado la cantidad
de cuadernos que se quieren comprar e imprima el importe total a pagar.

Ejemplo de entrada:
5

Ejemplo de salida:
El importe a pagar es $270.00
*/

#include <stdio.h>

int main(void)
{
    int cant, precio;
    printf("Ingrese la cantdad de cuadernos a comprar: ");
    scanf("%d", &cant);
    if (cant >= 4)
    {
        precio = 54;
    }
    else
    {
        precio = 60;
    }

    if (cant >= 0)
    {
        printf("El total a pagar es: %d\n", cant * precio);
    }
    else
    {
        printf("El valor ingresado no es una cantidad");
    };

    return 0;
}