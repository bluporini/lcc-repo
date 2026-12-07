// Clase 13/08/26

/* Como parte de una aplicación para observar el clima, se pide clasificar una temperatura según
la siguiente clasificación:

"No Olvidar Bufanda (NOB)" (menos de 0 grados);

"Frío (F)" (entre 0 y 15 grados);

"Agradable (A)" (entre 15 y 25 grados);

"Realmente Caluroso (RC)" (más de 25 grados);

Escribamos un programa que, dada una temperatura ingresada por el usuario, indique la temperatura
según la clasificación.
*/

#include <stdio.h>

int main(void)
{
    float temperatura;
    scanf("%f", &temperatura);
    if (temperatura < 0)
        printf("NOB\n");
    else if (temperatura < 15)
        printf("F\n");
    else if (temperatura < 25)
        printf("A\n");
    else
        printf("RC\n");
    return 0;
}