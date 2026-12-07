/*
Práctica 4.

Ejercicio 16. La sucesión de Fibonacci se define así:

fib(n) = | 0 si n = 0
         | 1 si n = 1
         | fib(n − 1) + fib(n − 2) si n >= 2

Escribí una función recursiva fibonacci que reciba un entero n mayor o igual que 0 y devuelva
fib(n). Notá que acá el caso recursivo hace dos llamadas, y que hay que usar el valor que
devuelve cada una de las dos para armar la respuesta.

Probala primero con valores chicos de n. Después probá con n igual a 40, y finalmente con
n igual a 45. ¿Tarda lo que esperabas? Fijate que entre 40 y 45 sólo hay cinco números de
diferencia, pero el tiempo que tarda no crece ni por asomo en esa proporción.
*/

int fib(int n)
{
    if (n == 0)
    {
        return 0;
    } else if (n == 1) 
    {
        return 1;
    } else 
    {
        return fib(n-1) + fib(n-2);
    }
}