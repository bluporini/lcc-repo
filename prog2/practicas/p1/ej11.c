/*
Práctica 1

Ejercicio 11. La fórmula para calcular la distancia Euclidiana entre dos puntos
en un plano es una aplicación del Teorema de Pitágoras. Si (x1, y1) y (x2, y2)
representan las coordenadas de dos puntos, la distancia d entre ellos se calcula
utilizando la siguiente fórmula:

d = \sqrt{(x2 − x1)^2 + (y2 − y1)^2}

Escribí un programa que, primero, pida por teclado dos caracteres que serán los
nombres de los puntos. Luego, pedí para cada punto que se ingresen por teclado
las coordenadas. Finalmente, calculá la distancia entre ambos puntos y almacená
el resultado en una variable capaz de guardar números con decimales. Utilizá una
única llamada a la función printf para mostrar por pantalla un mensaje que incluya
los dos puntos con sus nombres con el formato de par ordenado, seguido de la
distancia calculada.

Ayuda: Para calcular el cuadrado de las restas, investigá el uso de la función pow
de la biblioteca math.h.

Ejemplo de ejecución:
Ingrese los nombres de los puntos:
p
q
Ingrese las coordenadas del punto p:
0
0
Ingrese las coordenadas del punto q:
3
4
La distancia entre el punto p = (0, 0) y el punto q = (3, 4) es 5.00
*/

#include <stdio.h>
#include <math.h>

int main(void)
{
    // Definimos las entrada que va a ingresar el usuario y luego le pedimos
    // que las ingrese por pantalla.
    float x1, x2, y1, y2;
    char p1, p2;

    printf("Ingrese los nombres de los puntos:\n");
    scanf(" %c", &p1); // El espacio antes de %c hace que scanf ignore espacios y saltos de línea.
    scanf(" %c", &p2);

    printf("Ingrese las coordenadas del punto %c:\n", p1);
    scanf("%f", &x1);
    scanf("%f", &y1);

    printf("Ingrese las coordenadas del punto %c:\n", p2);
    scanf("%f", &x2);
    scanf("%f", &y2);

    // Calculamos ls ditancia entre p1 y p2, y luego imprimimos el resultado
    // en pantalla.
    double dist = sqrt(pow((x1 - x2), 2) + pow((y1 - y2), 2));
    printf("La distancia entre el punto %c = (%2.f,%2.f) y el punto %c = (%2.f,%2.f) es %2.f\n",
           p1, x1, y1, p2, x2, y2, dist);

    return 0;
}