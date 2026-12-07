/*
Práctica 1

Ejercicio 2. El/la lector/a atento/a ha notado que printf imprime seis decimales en los tipos float
y double ¿Cómo se le puede decir a C cúantos decimales quiero imprimir en los tipos float y double?
Buscá la respuesta o consultala con la cátedra.
*/

#include <stdio.h>

int main(void)
{
    float n = 123.123123123;
    printf("%.2f\n", n);

    return 0;
}