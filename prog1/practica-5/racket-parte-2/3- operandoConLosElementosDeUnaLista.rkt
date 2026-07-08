;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-intermediate-reader.ss" "lang")((modname |3- Operando con los elementos de una lista|) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
; ------------------------------------------------------- ;
; Programación 1 - Práctica 5, parte 2 - Sección 2        ;
; Operando con los elementos de una lista                 ;
; ------------------------------------------------------- ;

(require 2htdp/image)
(require 2htdp/universe)

; Ejercicio 13. Diseñe una función prod que multiplica los elementos de una lista de números. Para la lista vacía, devuelve 1.

; prod : Listof(Number) -> Number

(check-expect (prod (list 1 2 3 4 5)) 120)
(check-expect (prod '()) 1)

(define (prod l)
  (foldr * 1 l)
  )

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-

; Ejercicio 14. Diseñe una función pegar que dada una lista de strings, devuelve el string que se obtiene de concatenar todos los elementos de la lista.

; pegar : Listof(String) -> String

(check-expect (pegar (list "Las " "lis" "tas " "son " "complicadas" ".")) "Las listas son complicadas.")
(check-expect (pegar '()) "")

(define (pegar l)
  (foldr string-append "" l)
  )

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-

; Ejercicio 15. Diseñe una función maximo que devuelve en máximo de una lista de naturales. Para la lista vacía, devuelve 0.

; maximo : Listof(Number) -> Number

(check-expect (maximo (list 23 543 325 0 75)) 543)
(check-expect (maximo '()) 0)

(define (maximo l)
  (foldr max 0 l)
  )

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-

; Ejercicio 16. Diseñe una función todos-verdaderos, que dada una lista de booleanos, devuelve #true si todos los elementos de la lista son #true, y #false en caso contrario. Por convención, devuelve #true para la lista vacía.

; andTrue : Boolean Boolean -> Boolean
; Retorna true si ambas entradas son true. En caso contrario, retorna false

(define (andTrue b m)
  (and b m)
  )

; todos-verdaderos : Listof(Boolean) -> Boolean

(check-expect (todos-verdaderos (list #true #true #true)) #true)
(check-expect (todos-verdaderos (list #true #false #true #true)) #false)
(check-expect (todos-verdaderos (list #false)) #false)
(check-expect (todos-verdaderos '()) #true)

(define (todos-verdaderos l)
  (foldr andTrue #true l)
  )

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-

; Ejercicio 17. Diseñe una función largo, que dada una lista, devuelve el largo de la lista.

; sumarUno : Any Number > Number
; función que retorna 1 + el número del segundo argumento

(define (sumarUno a n)
  (+ n 1)
  )

; largo : List -> Number

(check-expect (largo (list 1 2 3 4 "5" "6" #true)) 7)
(check-expect (largo (list 1 2 3)) 3)
(check-expect (largo '()) 0)

(define (largo l)
  (foldr sumarUno 0 l)
  )

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-
