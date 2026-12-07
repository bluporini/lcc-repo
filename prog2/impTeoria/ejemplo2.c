// Clase 13/08/26

#include <stdio.h>

/* primer ejemplo de condicional */
/* calculamos el máximo de dos números*/

// Dante necesita que identemos en el if por más que no es necesario.

int main(void)
{
    int a, b, max;
    scanf("%d %d", &a, &b);
    if (a > b)
    {
        max = a; // Definimos max a modo de no equivocarnos a futuro.
        b = b;   // Pedido de Dante. Agramos b = b después.
    }
    else
        max = b;
    printf("El mayor entre %d y %d es %d\n", a, b, max);
    return 0;
}
