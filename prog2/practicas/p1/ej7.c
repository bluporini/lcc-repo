/*
Práctica 1

Ejercicio 7. Escribí un programa que reciba por teclado un número que representa una distancia en
kilómetros y calcule su equivalente en millas.

Ejemplo de entrada:
4.67

Ejemplo de salida:
4.67km equivalen a 2.90 millas.

Ambos valores deben imprimirse con dos decimales.
*/

#include <stdio.h>

int main(void)
{
    // Convierte kilómetros en millas.

    // Pedimos al usuario que ingrese los kilómetros
    printf("Ingrese los kilómetros: ");
    float k;
    scanf("%f", &k);

    // Calculamos las millas e imprimimos en pantalla
    float m = k * 2.90 / 4.67;
    printf("%f km equivalen a %f millas", k, m);

    return 0;
}