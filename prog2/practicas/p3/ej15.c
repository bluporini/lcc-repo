/*
Práctica 3.

Ejercicio 15. Escribí un programa que simule una calculadora muy simple. Cada vez, el
programa debe mostrar un menú así:

1) Sumar dos números
2) Restar dos números
3) Salir
Elegí una opción:

Si el usuario elige la opción 1 o 2, el programa debe pedirle dos números, mostrar el resultado
de la operación elegida, y volver a mostrar el menú. Si elige la opción 3, el programa debe
terminar. El menú tiene que mostrarse al menos una vez, incluso si el usuario elige salir de
entrada.
*/

#include <stdio.h>

int main(void)
{
    int cond_salida = 1, ent_usuario;
    while (cond_salida)
    {
        // Interfaz del usuario.
        printf("1) Sumar dos números\n");
        printf("2) Restar dos números\n");
        printf("3) Salir\n");
        printf("Elegí una opción: ");
        scanf("%d", &ent_usuario);

        // Salida
        if (ent_usuario == 3)
        {
            cond_salida = 0;
        }

        // Calculara de suma
        if (ent_usuario == 1)
        {
            float num1, num2;
            printf("\nSUMA\n====\n\n");
            printf("Ingrese un número: ");
            scanf("%f", &num1);
            printf("Ingrese otro número: ");
            scanf("%f", &num2);
            num1 = num1 + num2;
            printf("\nLa suma es: %.2f\n\n", num1);
        }

        // Calculara de resta
        if (ent_usuario == 2)
        {
            float num1, num2;
            printf("\nRESTA\n=====\n\n");
            printf("Ingrese un número: ");
            scanf("%f", &num1);
            printf("Ingrese otro número: ");
            scanf("%f", &num2);
            num1 = num1 - num2;
            printf("\nLa resta es: %.2f\n\n", num1);
        }
    }
}