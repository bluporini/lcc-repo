/*
Práctica 4.

Ejercicio 14. En la Práctica 3 escribiste una calculadora que mostraba un menú, y según la
opción elegida pedía dos números y mostraba el resultado de sumarlos o restarlos, repitiendo
todo hasta que se eligiera salir. En esa versión, las cuentas estaban escritas dentro del main,
mezcladas con el menú y con la lectura de los datos.

Reescribila ahora de manera que cada operación viva en su propia función: una función sumar
y una función restar, cada una recibiendo los dos números y devolviendo el resultado (ojo:
la función calcula y devuelve, no imprime; el printf sigue estando en main). Así, main queda
ocupándose solamente de mostrar el menú, leer la opción y los dos números, llamar a la función
que corresponda, e imprimir el valor que ésta le devolvió.

Cuando la tengas andando, agregale dos operaciones más al menú: multiplicar y dividir. Hacelo
en las dos versiones, la de la Práctica 3 y ésta. ¿En cuál te resultó más fácil agregarlas? ¿Cuál
de las dos te resulta más fácil de leer, ya terminadas?
*/

#include <stdio.h>

/* Suma dos números de tipo float */
float sumar(float x, float y);

/* Multiplica dos números de tipo float*/
float multiplicar(float x, float y);

/* Restar dos números de tipo float*/
float restar(float x, float y);

/* Dividir dos números de tipo float siendo el segundo
distinto de cero. */
float dividir(float x, float y);

int main(void)
{
    int cond_salida = 1, ent_usuario;
    while (cond_salida)
    {
        // Interfaz del usuario.
        printf("1) Sumar dos números\n");
        printf("2) Restar dos números\n");
        printf("3) Multiplicar dos números\n");
        printf("4) Dividir dos números\n");
        printf("5) Salir\n");
        printf("Elegí una opción: ");
        scanf("%d", &ent_usuario);

        // Salida
        if (ent_usuario == 5)
        {
            cond_salida = 0;
        }

        float num1, num2;

        // Calculadora de suma
        if (ent_usuario == 1)
        {
            float num1, num2;
            printf("\nSUMA\n====\n\n");
            printf("Ingrese un número: ");
            scanf("%f", &num1);
            printf("Ingrese otro número: ");
            scanf("%f", &num2);
            
            printf("\nLa suma es: %.2f\n\n", restar(num1, num2));
        }

        // Calculadora de resta
        if (ent_usuario == 2)
        {
            float num1, num2;
            printf("\nRESTA\n=====\n\n");
            printf("Ingrese un número: ");
            scanf("%f", &num1);
            printf("Ingrese otro número: ");
            scanf("%f", &num2);
            
            printf("\nLa resta es: %.2f\n\n", restar(num1, num2));
        }

        // Calculadora de multiplicación
        if (ent_usuario == 3)
        {
            float num1, num2;
            printf("\nMULTIPLICACIÓN=====\n\n");
            printf("Ingrese un número: ");
            scanf("%f", &num1);
            printf("Ingrese otro número: ");
            scanf("%f", &num2);
            
            printf("\nLa multiplicación es: %.2f\n\n", multiplicar(num1, num2));
        }

        // Calculadora de división
        if (ent_usuario == 4)
        {
            float num1, num2;
            printf("\nDIVISIÓN=====\n\n");
            printf("Ingrese un número: ");
            scanf("%f", &num1);
            printf("Ingrese otro número: ");
            scanf("%f", &num2);
            
            if (num2 == 0)
            {
                printf("Error. División por cero.");
            } else
            {
                printf("\nLa división es: %.2f\n\n", dividir(num1, num2));
            }
        }
    }

    return 0;
}

/* Suma dos números de tipo float */
float sumar(float x, float y)
{
    return x + y;
}

/* Suma dos números de tipo float */
float restar(float x, float y)
{
    return x - y;
}

/* Multiplica dos números de tipo float */
float multiplicar(float x, float y)
{
    return x * y;
}

/* Dividir dos números de tipo float siendo el segundo
distinto de cero. En caso de ser el segundo nulo, retorna
un error. */
float dividir(float x, float y)
{
    if(y==0)
    {
        return 0;
    } else
    {
        return x / y;
    }
}