/*
Práctica 4.

Ejercicio 17. La raíz digital de un número se calcula sumando sus dígitos, y si el resultado
tiene más de un dígito, volviendo a sumar los dígitos de ese resultado, y así hasta quedarse
con un único dígito. Por ejemplo, para 9875: 9 + 8 + 7 + 5 = 29, y como 29 tiene dos dígitos,
seguimos: 2 + 9 = 11, y otra vez: 1 + 1 = 2. La raíz digital de 9875 es 2.

Escribí dos funciones que calculen la raíz digital de un entero positivo:

a) raizDigitalRecursiva, que se llame a sí misma.
b) raizDigitalIterativa, que use un ciclo.

Las dos pueden usar la función sumaDigitos del Ejercicio 15; lo que cambia entre una y otra
es cómo repiten ese proceso hasta quedarse con un solo dígito. Comprobá desde main que las
dos devuelven lo mismo.

Ayuda para la versión recursiva: pensá bien cuál es el caso base, o sea en qué situación ya se
puede devolver el número tal cual, sin hacer otra llamada.
*/

#include <stdio.h>

/* Calcula la suma de los dígitos de un número. */
long int sumaDigitos(long int n);

/* Calcula la raíz digital de forma recursiva. */
long int raizDigitalRecursiva(long int n);

/* Calcula la raiz digital con un ciclo. */
long int raizDigitalIterativa(long int n);

int main(void)
{
    long int n;
    printf("Ingrese un número entero: ");
    scanf("%ld", &n);

    printf("La raíz digital recursiva es: %ld\n", raizDigitalRecursiva(n));
    printf("La raíz digital iterativa es: %ld\n", raizDigitalIterativa(n));

    return 0;
}

/* Calcula la suma de los dígitos de un número. */
long int sumaDigitos(long int n)
{
    long int suma = 0;
    int cond = 1;
    while (cond)
    {
        suma += n % 10;

        if ((n / 10) < 1)
        {
            cond = 0;
        } else
        {
            n = n / 10;
        }
    }

    return suma;
}

/* Calcula la raíz digital de forma recursiva.
Implementa un if con el caso base (< 10) y un else
con un llamado a sí misma compuesta con la función sumaDigitos
que calcula la suma de los dígitos de un int. */
long int raizDigitalRecursiva(long int n)
{
    if (n < 10)
    {
        return n;
    } else
    {
        return raizDigitalRecursiva(sumaDigitos(n));
    }
}


/* Calcula la raiz digital con un ciclo. 
Implementa un ciclo while con un llamado a la función sumaDigitos
que calcula la suma de los dígitos de un int. */
long int raizDigitalIterativa(long int n)
{
    while (n >= 10)
    {
        n = sumaDigitos(n);
    }

    return n;
}