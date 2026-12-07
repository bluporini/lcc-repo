/*
Práctica 3.

Ejercicio 9. Escribí un programa que tenga guardada una contraseña
fija en el código, y le pida al usuario que la ingrese. El programa
no debe permitirle continuar hasta que la ingrese correctamente, pero
como máximo puede intentarlo 3 veces: si agota los intentos, el programa
debe terminar informando que se bloqueó el acceso.

Ayuda: la condición del while tiene que tener en cuenta dos cosas a la vez
(si la contraseña todavía está mal, y si todavía quedan intentos). Repasá
cómo combinar condiciones con operadores lógicos, visto en la práctica anterior.
*/

#include <stdio.h>

// Constraseña guardada en el sistema
#define PASS 1234
#define MAX_INTENTOS 3

int main(void)
{
    // Definimos la contraseña y le pedimos al usuario que la ingrese.
    int pass_ingresado;
    printf("Ingrese una contraseña numérica: ");
    scanf("%d", &pass_ingresado);

    // Verificamos si la constraseña ingresada es es válida
    // En caso contrario, vuelve a pedir que ingresa una contraseña.
    int intentos_restantes = MAX_INTENTOS;
    int acceso = 0;
    while ((intentos_restantes > 0) && acceso)
    {
        if (pass_ingresado == PASS)
        {
            acceso = 1;
        }
        else
        {
            printf("Error: Contraseña incorrecta. Quedan %d intentos.\n", intentos_restantes);
            printf("Ingresa nuevamente la contraseña: ");
        }
        scanf("%d", &pass_ingresado);
        intentos_restantes--;
    }

    // Si el usuario tiene acceso, lo imprimos en pantalla.
    // Pasado 3 intentos, el usuario se "bloquea" e imprime un mensaje.
    if (acceso)
    {
        printf("Contraseña correcta! Acceso permitido.\n");
    }
    else
    {
        printf("Usuario bloqueado.\n");
    }

    return 0;
}