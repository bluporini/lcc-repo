/*
Práctica 2

Ejercicio 14. En un parque de diversiones, el ingreso a una montañaa rusa
está sujeto a ciertas reglas. Si la persona tiene menos de 15 años, debe
estar acompañada de un adulto. Además, por motivos de seguridad, no puede
ingresar nadie que mida menos de 1,40 metros. Escribí un programa que pida
por teclado la altura y edad de la persona, y si está o no acompañada por un
mayor (podés, por ejemplo, pedir que ingrese 1 si está acompañada, y 0 si
no). Imprimí por pantalla el mensaje "Acceso Permitido" o "Acceso Denegado"
según corresponda.

Resolvé el ejercicio utilizando un único bloque if-else.
*/

#include <stdio.h>

int main(void)
{
    int edad, acomp;
    float altura;

    printf("Ingrese la edad: ");
    scanf("%d", &edad);

    printf("Ingrese la altura: ");
    scanf("%f", &altura);

    printf("Ingrese 1 si está acompañado o 0 en caso contrario: ");
    scanf("%d", &acomp);

    if ((altura > 1.40) && (((edad < 15) && acomp) || (edad >= 15)))
    {
        printf("Acceso permitido. \n");
    }
    else
    {
        printf("Acceso degenado.\n");
    }

    return 0;
}