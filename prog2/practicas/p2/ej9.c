/*
Práctica 2

Ejercicio 9. Simplificá el siguiente código de forma que sean necesarias menos
comparaciones.

if (Edad > 64) printf("Seguridad Social");
if (Edad < 18) printf("Exento");
if ((Edad >= 18) && ( Edad < 65) ) printf("Imposible");
*/

int main(void)
{
    // Pide una edad e imprime:
    // "Exento" si la edad es menor a 18,
    // "Imposible" si la edad es mayor o igual a 18 y menor a 65,
    // "Seguridad social" si la edad es mayor o igual a 65.

    int edad;
    printf("Ingrese una edad: ");
    scanf("%d", &edad);

    if (edad < 18)
    {
        printf("Exento");
    }
    else if (edad < 65)
    {
        printf("Imposible");
    }
    else
    {
        printf("Seguridad Social");
    }

    return 0;
}