/*
Práctica 4.

Ejercicio 15. Escribí una función recursiva sumaDigitos que reciba un número entero positivo 
y devuelva la suma de sus dígitos. Por ejemplo, sumaDigitos(507) debe devolver 12.

Ayuda: n % 10 da el último dígito de n, y n / 10 (división entera) da el número sin ese último
dígito. Pensá cuál es el caso base.
*/

int sumaDigitos(int n)
{
    int suma = 0;
    do
    {
        suma = n % 10;
        n = n / 10;
    } while (n < 10);

    return suma;
}