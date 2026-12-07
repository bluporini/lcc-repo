// Clase 13/08/26

#include <stdio.h>

/* valor absoluto de un número */

int main(void)
{
    int a;
    scanf("%d", &a);
    if (a < 0)
        a = -a;
    printf("El valor absoluto de %d es %d\n", a);
    return 0;
}