#include <stdio.h>

int main(void)
{
    int n = 42; /* guarda un entero*/
    int *p = NULL; /* p es un puntero a entero */
    p = &n;
    *p = 84;
    printf("p = %p, n = %d\n", p, n);

    return 0;
}