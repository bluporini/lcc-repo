/*
Práctica 1

Ejercicio 9. Escribí un programa diseñado para pagar la cuenta de un restaurante.
El programa debe recibir por teclado dos números reales: el monto total de la comida
y el porcentaje de propina que se desea dejar.

El programa debe calcular el monto en dinero de la propina y el total final a pagar
(comida más propina). Utilizá variables distintas para almacenar el monto base, el
porcentaje, el valor calculado de la propina y el total final.

Ejemplo de entrada:
4500.50
15.0

Ejemplo de salida:
Monto de la propina: $675.07
Total a pagar: $5175.57
*/

#include <stdio.h>

int main(void)
{
    // Declaramos las variables
    float monto, porc_propina;

    // Pedimos al usuario que ingrese el monto y el porcentaje de propina.
    printf("Ingrese el monto: ");
    scanf("%f", &monto);

    printf("Ingrese el porcentaje de propina (0-100): ");
    scanf("%f", &porc_propina);

    // Calculamos el monto de la propina y el total a pagar, y luego lo
    // imprimimos en pantalla.
    float monto_propina = monto * (porc_propina / 100);
    float monto_total = monto_propina + monto;

    printf("Monto de la propina: $%2.f\n", monto_propina);
    printf("Total a pagar: $%2.f\n", monto_total);

    return 0;
}