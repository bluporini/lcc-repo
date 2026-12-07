/*
Práctica 4

Ejercicio 7. Escribí una función cuadrado que reciba un número real (double) y devuelva
su cuadrado.

Usando esa función junto con sqrt (de math.h, que ya usamos en la Práctica 3), escribí un
programa que le pida al usuario las coordenadas de dos puntos del plano, (x1, y1) y (x2, y2), y
calcule la distancia entre ellos con la f´ormula

\sqrt( (x2 − x1)^2 + (y2 − y1)^2)

Intentá escribir esa cuenta combinando las llamadas a cuadrado y sqrt directamente, en vez
de guardar cada cuadrado en una variable aparte.
*/

#include <math.h>
#include <stdio.h>
#include <stdlib.h>

// Computa el cuadrado del número real dado.
double cuadrado(double x);

// Computa la distancia entre los dos puntos del plano dados.
double distancia(double x1, double x2, double y1, double y2);

int main(void)
{
    double x1, x2, y1, y2;

    printf("Ingrese las coordenadas del primer punto: ");
    scanf("%lf %lf", &x1, &y1);

    printf("Ingrese las coordenadas del segundo punto: ");
    scanf("%lf %lf", &x2, &y2);

    double d = distancia(x1, x2, y1, y2);
    printf("La disntacia entre ambos puntos es: %lf\n", d);

    return EXIT_SUCCESS;
}

// Computa el cuadrado del número real dado.
// Ejemplo: ...
double cuadrado(double x) { return (x * x); }

// Computa la distancia entre dos puntos del plano dados.
// Ejmeplo: ...
double distancia(double x1, double x2, double y1, double y2)
{
    return sqrt(cuadrado(x2 - x1) + cuadrado(y2 - y1));
}