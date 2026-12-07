/*
Práctica 1

Ejercicio 12. Creá una variable de tipo entero de nombre x. Usala para leer un
valor por teclado y a continuación mostralo por pantalla. Repetí este fragmento de
código, en main, tantas veces como quieras.

Tu código debería verse de la siguiente manera:
int main(void) {
    int x;
    scanf(...);
    printf(...);
    ...
    scanf(...);
    printf(...);
    return 0;
}

¿Qué sucede con la variable x luego de cada scanf? De manera breve, respondé cómo
se relaciona esto con el paradigma imperativo, y qué diferencia encontrás con el
paradigma funcional visto en Programación I (diferencia con Racket).
*/

#include <stdio.h>

int main(void)
{
    int x;

    scanf("%d", &x);
    printf("%d\n", x);

    scanf("%d", &x);
    printf("%d\n", x);

    scanf("%d", &x);
    printf("%d\n", x);

    scanf("%d", &x);
    printf("%d\n", x);

    scanf("%d", &x);
    printf("%d\n", x);

    scanf("%d", &x);
    printf("%d\n", x);

    scanf("%d", &x);
    printf("%d\n", x);

    scanf("%d", &x);
    printf("%d\n", x);

    scanf("%d", &x);
    printf("%d\n", x);

    scanf("%d", &x);
    printf("%d\n", x);

    scanf("%d", &x);
    printf("%d\n", x);

    return 0;
}