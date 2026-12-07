/* Clase 11/08/25 */

#include <stdio.h>

int main(void)
{
    int n; // Declaramos la variable n
    printf("Ingresá un número entero:");
    scanf("%d", &n);                        // Guardamos en &n la entrada
    printf("Ingresaste el número %d\n", n); // Usamos n para imprimir en pantalla
    return 0;
}

/*
En consola:
gcc ejemplo1.c -0 salida
./ salida
*/