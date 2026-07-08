;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-intermediate-reader.ss" "lang")((modname |Practica 5.1.1 - Introduccion|) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
; ------------------------------------- ;
; Programación 1 - Práctica 5, parte 1. ;
; --------------------------------------;

; Ejercicio 1. Cree una lista de Contactos con cinco nombres.
; -----------------------------------------------------------

(cons "Ana"
      (cons "Brian"
            (cons "Beto"
                  (cons "Ceci"
                        (cons "Dai" '() )))))


; %-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%

; Ejercicio 2. Explique por qué la siguiente lista
; ------------------------------------------------

; (cons "1" (cons "2" '()))

; es un ejemplo de lista de Contactos y por qué (cons 2 '()) no lo es.

#|
Rta: Pues en el segundo caso, 2 no tiene comillas por lo que no es de tipo List String sino List Number.
|#


; %-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%

; Ejercicio 3. Diseñe las listas de valores booleanos. Este tipo de dato debe permitir listas de cualquier longitud.
; ------------------------------------------------------------------------------------------------------------------

#|
; Rta: Una lista de valores booleanos, denotada 'Listbool', es:
- una lista vacia '() o
- una expresión del tipo (cons Bool Listbool)
|#
