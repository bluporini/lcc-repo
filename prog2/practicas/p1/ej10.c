/*
Práctica 1

Ejercicio 10. En muchas materias, la calificación final no es un promedio
tradicional, sino un promedio ponderado donde cada exámen tiene un peso
distinto en la nota. Escribí un programa que reciba por teclado tres números
reales correspondientes a las notas de tres parciales.

El programa debe calcular e imprimir la nota final sabiendo que:

- El primer parcial vale el 20% de la nota final.
- El segundo parcial vale el 30% de la nota final.
- El tercer parcial vale el 50% de la nota final.

Ejemplo de entrada:
7.00
6.50
8.00

Ejemplo de salida:
La nota final es 7.35

Sugerencia: Para organizar mejor tu código, utilizá tres variables auxiliares
para calcular y guardar el aporte fraccional de cada parcial antes de sumarlos
para obtener la nota final.
*/

#include <stdio.h>

int main(void)
{
    // Definimos las variables para alamacenar las tres notas y le pedimos al
    // usuario que las ingrese.
    float n1, n2, n3;

    prinf("Ingrese la primera nota: ");
    scanf("%f", &n1);

    printf("Ingrese la segunda nota: ");
    scanf("%f", &n2);

    printf("Ingrese la tercera nota: ");
    scanf("%f", &n3);

    // Calculamos el aporte de cada nota a la nota final, y luego sumamos.
    float p1 = n1 * 0.2;
    float p2 = n2 * 0.3;
    float p3 = n3 * 0.5;

    float notaFinal = p1 + p2 + p3;
    prinf("La nota final es %f", notaFinal);

    return 0;
}