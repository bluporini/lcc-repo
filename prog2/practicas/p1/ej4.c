/*
Práctica 1

Ejercicio 4. Escribí un programa que:

a) Declare dos variables n y x de tipo int y float respectivamente, inicializadas a 22 y 0.571356.
b) Imprima ambos valores. El valor de x debe imprimirse con tres decimales.
*/

#include <stdio.h>

int main(void)
{
    int n = 22;
    float x = 0.571356;
    printf("%i\n", n);
    printf("%.3f\n", x);

    return 0;
}
