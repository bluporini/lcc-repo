/*
Práctica 2.

Ejercicio 3. Escribí un programa que lea por teclado la velocidad de un
vehículo (un número real, en km/h) y, únicamente si supera los 130 km/h,
imprima el mensaje "Multado por exceso de velocidad".
*/

#include <stdio.h>

int main(void)
{
    float v;
    printf("Ingrese la velocidad del vehículo: ");
    scanf("%f", &v);

    if (v > 130)
    {
        printf("Multado por exceso de velocidad");
    }

    return 0;
}