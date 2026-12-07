/*
Práctica 2.

Ejercicio 15. Retomá tu solución al ejercicio del Teorema de Herón
de la práctica anterior, y modificalo para que valide:

- que los tres lados ingresados sean positivos
- que los lados ingresados puedan formar un triángulo 2

antes de calcular el área. Si alguno no lo es, imprimí un mensaje de
error y no realices el cálculo.
*/

#include <stdio.h>
#include <math.h>

int main(void)
{
    // Calculamos el área de un triángulo por la fórmul de Nerón.

    // Definimos los lados del triángulo
    float a, b, c;

    // Pedimos al usuario que ingrese los lados
    printf("Ingresá el primer lado: ");
    scanf("%f", &a);
    printf("Ingresá el segundo lado: ");
    scanf("%f", &b);
    printf("Ingresá el tercer lado: ");
    scanf("%f", &c);

    // cond determian si con los datos ingresados, existe un triángulo con esos
    // lados.
    int cond = ((a > 0) && (b > 0) && (c > 0) && (a + b > c) && (a + c > b) && (c + b > a));

    if (cond)
    {
        // Calculamos el área e imprimimos en pantalla
        float s, area;
        s = (a + b + c) / 2;
        area = sqrt(s * (s - a) * (s - b) * (s - c));
        printf("El área del triángulo es: %f\n", area);
    }
    else
    {
        printf("Los valores ingresados no forman un triángulo.\n");
    }

    return 0;
}