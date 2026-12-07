/*
Práctica 2

Ejercicio 20. Retomá el ejercicio de los cuadernos de El lápiz curioso (cada uno cuesta $60,
o $54 si se compran 4 o más), y resolvelo usando el operador ternario: guardá en una variable el
precio unitario que corresponda según la cantidad, y con ese valor calculá e imprimí el importe
total a pagar.
*/

#include <stdio.h>

// Definimos las contantes de los precios
const float COSTO_MINIMA = 60;
const float COSTO_GRANDE = 54;

// Calcula el importe total a pagar por lo cuadernos de El lápiz curioso.
int main(void)
{
    // Pedimos al usuario que ingrese la cantidad de ejemplares a comprar.
    int n;
    printf("Ingrese el número de ejemplares: ");
    scanf("%d", &n);

    // Calculamos el monto y lo imprimimos en pantalla.
    float precio_unitario = (4 <= n) ? (COSTO_GRANDE * n) : (COSTO_MINIMA * n);
    printf("Importe total a pagar: %.2f\n", precio_unitario);
    return 0;
}