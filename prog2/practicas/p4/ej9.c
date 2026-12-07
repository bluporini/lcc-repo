/*
Práctica 4.

Ejercicio 9. Vamos a resolver dos veces el mismo problema: calcular la suma de los primeros
n múltiplos de 3 (el mismo que ya resolviste con un for en la Práctica 3). Escribí, en un mismo
programa, estas dos funciones:

a) sumaMultiplosIterativa(n), usando un ciclo. Podés reaprovechar lo que hiciste en
la Práctica 3, pero ahora dentro de una función que devuelva el resultado, en vez de
imprimirlo.

b) sumaMultiplosRecursiva(n), sin usar ningún ciclo. Pensá primero cuál es el caso base,
y cuál es el caso recursivo.

Desde main, llamá a las dos con el mismo n e imprimí los dos resultados, para comprobar que
coinciden. Probá con varios valores de n.
*/

#include <stdio.h>

// Calcula la suma de los primeros n múltiplos de 3 usando un ciclo.
int sumaMultiplosIterativa(int n);

// Calcula la suma de los primeros n múltiplos de 3 de forma recursiva.
int sumaMultiplosRecursiva(int n);


int main(void)
{
    setbuf(stdout, NULL);
    // Le pedimos la usuario que ingrese el número de múltiplos a sumar y el modo
    // (recursivo = 1, ciclo = 0).

    int n=2, modo=1;
    printf("Ingrese un numero natural o cero: ");
    scanf("%d", &n);
    printf("Vamos a calcular la suma de los primeros n múltiplos de 3.\n");
    printf("Ingrese 1 si lo quiere de forma recursiva o 0 si lo quiere con un ciclo: ");
    scanf("%d", &modo);
    
    // Imprimimos el resultado según el modo elegido.
    
    int suma_mult_3;
    if (modo) 
    {
        suma_mult_3 = sumaMultiplosRecursiva(n);
    } else 
    {
        suma_mult_3 = sumaMultiplosIterativa(n);
    }

    printf("La suma es %d\n", suma_mult_3);
    
    return 0;
}

/* Calcula la suma de los primeros n múltiplos de 3 usando
un ciclo. */

int sumaMultiplosIterativa(int n)
{

    int i = 0;
    int suma = 0;

    while(i <= n)
    {
        suma += 3*i;
        i++;
    }

    return suma;
}

/* Calcula la suma de los primeros n múltiplos de 3 de forma
recursiva. */

int sumaMultiplosRecursiva(int n)
{
    if (n==0)
    {
        return 0;
    } else {
        return sumaMultiplosRecursiva(n-1) + 3*n;
    }
}