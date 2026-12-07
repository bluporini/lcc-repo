/*
Práctica 2.

Ejercicio 17. Escribí un programa que lea por teclado dos números enteros a y b, y determine
si a es múltiplo de b, imprimiendo "Sí" o "No". Si b vale 0, considerá que la respuesta es "No"
(no tiene sentido dividir por 0).

Resolvé el ejercicio utilizando un único bloque if-else.
*/

#include <stdio.h>
#include <math.h>

int main(void)
{
    // Determina si un número es múltiplo de otro.

    // Definimos los números
    int a, b;

    // Pedimos al usuario que ambos números por separado.
    printf("Ingresá un número: ");
    scanf("%d", &b);
    printf("Ingrese un número que sospecha que es múltiplo del anterior: ");
    scanf("%d", &a);

    // Chequeamos que el radio sea positivo. En caso contrario, retornamos
    // un error.
    if (b == 0)
    {
        printf("No\n");
    }
    else if ((a % b) == 0)
    {
        printf("Sí\n");
    }
    else
    {
        printf("No\n");
    }

    return 0;
}