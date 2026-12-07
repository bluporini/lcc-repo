/*
Práctica 2.

Ejercicio 5. Escribí un programa que lea por teclado dos números
reales e imprima cuál de los dos es mayor. Podés asumir que nunca
se ingresarán dos números iguales.

Ejemplo de entrada:
3.50
8.20

Ejemplo de salida:
El mayor es 8.20
*/

#include <stdio.h>

int main(void)
{
    // Pide al ususario que ingrese dos números y
    // imprime el mayor de ellos en pantalla.

    float x, y;

    printf("Ingrese dos números: ");
    scanf("%f %f", &x, &y);

    if (x > y)
    {
        printf("El mayor es %f.\n");
    }
    else
    {
        printf("El mayor es %f.\n");
    }

    return 0;
}