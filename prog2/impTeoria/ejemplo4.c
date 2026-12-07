// clase 13/08/26

#include <stdio.h>

int main(void)
{
    int a, sgn;
    scanf("%d", &a);
    if (a > 0)
        sgn = 1;
    else if (a == 0)
        sgn = 0;
    else
        sgn = -1;
    printf("El signo de %d es %d", a, sgn);
    return 0;
}