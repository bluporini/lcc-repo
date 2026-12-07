/* Clase 11/08/25 */

#include <stdio.h> // estándar input output

/*
Una función f(x) : Dom -> Cod, en C tienen la definición

    Cod f (Dom x)

Cuando no tiene entrada, podemos usar void como nada.
*/

int main(void)
{
    printf("Hola Programación II\n");
    printf("Hoy es mates\t");
    printf("11 de agosto\n");
    return 0; // Retorna int. Ayuda a saber si la salida no tiene error
}

/*
En consola:
gcc ejemplo0.c -0 saludo
./ saludo
*/