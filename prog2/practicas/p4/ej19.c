/*
Práctica 4.

Ejercicio 19. En el Ejercicio 10 vimos una función recursiva que calcula baseexp restándole
1 al exponente en cada llamada, o sea que para calcular base^100 hace 100 llamadas. Se puede
hacer mucho mejor, aprovechando que elevar al cuadrado permite saltear la mitad del trabajo:

baseexp =   | 1                      si exp = 0
            | base^(exp/2)           si exp es par
            | base * base^(exp - 1)  si exp es impar

(en el caso par, exp/2 es una división exacta, porque exp es par).

Escribí una función recursiva potenciaRapida que implemente esa definición, y contá, para un
mismo exponente grande, cuántas llamadas hace cada una de las dos: ésta y la del Ejercicio 10.

Ayuda: en el caso par vas a necesitar el resultado de potenciaRapida(base, exp/2) dos
veces, para multiplicarlo por sí mismo. Guardalo en una variable y usá esa variable dos veces,
en vez de escribir la llamada dos veces. ¿Por qué te parece que importa la diferencia?
*/

#include <stdio.h>

