/*
Práctica 3.

Ejercicio 10. Escribí un programa que vaya leyendo notas (números reales) ingresadas por
el usuario y las vaya acumulando, hasta que se ingrese el valor −1 (que no es una nota real y
sólo se usa para indicar que no hay más para cargar). Al terminar, el programa debe imprimir
el promedio de las notas ingresadas.
*/

#include <stdio.h>

int main(void)
{
    // Definimos el número que ingresa el usuario, el promedio que acumula
    // la suma de las notas ingresadas y la cantidad de notas ingresadas.
    float num, prom = 0, cant = 0;
    while (num != -1)
    {
        printf("Ingrese una nota: ");
        scanf("%f", &num);
        prom += num;
        cant++;
    }

    // Calculamos el promedio con la suma de las notas dividido la cantidad de notas.
    // Imprimimos en pantalla lo obtenido.
    prom /= cant;
    printf("El promedio es: %.2f\n", prom);
    return 0;
}