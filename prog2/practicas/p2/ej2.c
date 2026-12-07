/*
Práctica 2

Ejercicio 2. Ejercicio 2. Escribí un programa que lea por teclado un número entero y,
únicamente si es múltiplo de 3, imprima el mensaje "Es múltiplo de 3".

Ayuda: el operador % calcula el resto de la división entera. Por ejemplo, 7 % 2 vale
1, y 9 % 3 vale 0.
*/

#include <stdio.h>

int main(void)
{
    // Imprime en pantalla "No es múltiplo de 3.\n" si el número ingresado
    // es múltiplo de 3. En caso contrario, no imprime nada.

    int n;
    printf("Ingrese el número entero: ");
    scanf("%d", &n);

    if (n % 3 == 0)
    {
        printf("Es múltiplo de 3.\n");
    }
    else
    {
        printf("No es múltiplo de 3.\n");
    }

    return 0;
}