/*
Práctica 2.

Ejercicio 6. Escribí un programa que lea por teclado la nota final de un/a
estudiante (un número real entre 0 y 10) e imprima "Aprobado" si la nota es
mayor o igual a 6, o "Desaprobado" en caso contrario.
*/

#include <stdio.h>

int main(void)
{
    // A partir del valor ingresado, determina si el valor cooresponde
    // a una nota entre 0 y 10, y determina si el estudiante aprobo el
    // examen con una nota entre 6 y 10.

    float nota;
    scanf("%f", &nota);

    if ((0 <= nota) && (nota < 6))
    {
        printf("Desaprobado.\n");
    }
    else if ((6 <= nota) && (nota <= 10))
    {
        printf("Aprobado.\n");
    }
    else
    {
        printf("El valor ingresado no es correcto.\n");
    }

    return 0;
}