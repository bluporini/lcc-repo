/*
Práctica 1

Ejercicio 6. El Teorema de Herón permite calcular el área de un triángulo cualquiera conociendo la
medida de sus tres lados. Si a, b, c representan la longitud de los lados de un triángulo, entonces

area(abc) = \sqrt{s.(s-a).(s-b).(s-c)}

donde s = (a+b+c)/2 es el semiperímetro del triángulo.

Escribí un programa que reciba por teclado las medidas de los tres lados, calcule el área del triángulo y
la imprima por pantalla. Podés usar el texto que quieras para el mensaje de salida.

Asumí también que se recibirán sólo números positivos.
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

    // Calculamos el área e imprimimos en pantalla
    float s, area;
    s = (a + b + c) / 2;
    area = sqrt(s * (s - a) * (s - b) * (s - c));
    printf("El área del triángulo es: %f", area);

    return 0;
}