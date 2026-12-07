/*
Práctica 1

Ejercicio 5. Escribí un programa que reciba por teclado dos números reales a y b que representan la
longitud de los catetos de un triángulo rectángulo e imprima por pantalla la medida de la hipotenusa.
Ejemplo de entrada:

4.00
3.00

Ejemplo de salida:

La hipotenusa de un triángulo rectángulo de catetos 4.00 y 3.00 mide 5.00

Puede asumir que siempre recibirá números positivos como entrada.
*/

#include <stdio.h>
#include <math.h>

int main(void)
{
    // Usamos la fórmula de Pitágoras para calcular la hipotenusa de un
    // triángulo rectángulo.

    // Definimos los catetos del triángulo rectángulo
    float a, b;
    printf("Ingresá el primer cateto: ");
    scanf("%f", &a);
    printf("Ingresá el segundo cateto: ");
    scanf("%f", &b);

    // Computamos la hipotenusa
    float h = sqrt(a * a + b * b);
    printf("La hipotenusa de un triángulo rectángulo de catetos %f y %f mide %.5f\n", a, b, h);

    return 0;
}