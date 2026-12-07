/*
Práctica 2.

Ejercicio 16. Escribí un programa que lea por teclado el radio de un círculo (un número real)
y, si es positivo, calcule e imprima su área. Si no es positivo, imprimí un mensaje de error.
*/

#include <stdio.h>
#include <math.h>

int main(void)
{
    // Calculamos el área de un círculo. Usamos la aproximación
    // de pi 3.1416.

    // Definimos el radio del círculo
    float r;

    // Pedimos al usuario que ingrese el radio
    printf("Ingresá el radio del cículo: ");
    scanf("%f", &r);

    // Chequeamos que el radio sea positivo. En caso contrario, retornamos
    // un error.
    if (r > 0)
    {
        // Calculamos el área e imprimimos en pantalla
        float area = 3.1416 * (r * r);
        printf("El área del círculo es: %.4f\n", area);
    }
    else
    {
        printf("Error. El radio no puede ser negativo o cero.\n");
    }

    return 0;
}