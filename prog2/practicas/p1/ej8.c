/*
Práctica 1

Ejercicio 8. Se puede realizar una división entre dos números utilizando /. En C,
el operador / tiene un comportamiento particular dependiendo de los tipos de datos
sobre los que opera.

Creá un programa que declare tres variables enteras. Usá scanf para pedirle al
usuario dos números, realizá la división del primero por el segundo, y
guardá el resultado en la tercera variable. Imprimí el resultado.

Probá el programa con distintos divisores y dividendos. ¿A qué operación
matemática equivale el operador / cuando se utiliza exclusivamente sobre números
enteros en C.
*/

#include <stdio.h>

int main(void)
{
    // Definimos los tres números y le pedimos al usuario que ingrese
    // dos de ellos.
    int a, b, c;

    printf("Ingrese un número: ");
    scanf("%d", &a);

    printf("Ingrese otro número: ");
    scanf("%d", &b);

    // Calculamos la disivión de los números ingresado e imprimimos
    // en pantalla el resultado.
    c = a / b;
    printf("El resulstado de la división entre %d y %d es %d.", a, b, c);
}