;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-intermediate-reader.ss" "lang")((modname |2- Numeros primos|) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
; ------------------------------------- ;
; Programación 1 - Práctica 7           ;
; Números primos                        ;
; La Criba de Eratóstenes               ;
; --------------------------------------;


(require 2htdp/batch-io)

#| ======================================================================================================

En el siglo III antes de Cristo, el filósofo Eratóstenes describió un método para encontrar todos los números
primos hasta un número predeterminado n.

La idea es la siguiente: se parte de una lista donde se encuentran todos los naturales entre 2 y n. Se repite el
siguiente procedimiento con los elementos de la lista:

1. Se marca el primer elemento -llamémosle k- como número primo.

2. Se borran todos los múltiplos de k de la lista (salvo k).

Una vez finalizado este procedimiento, tenemos la garantía que los números que quedaron marcados son todos
los números primos entre 2 y n.

El objetivo de este ejercicio es diseñar una función criba-eratostenes, que dado un natural n, devuelva una
lista con todos los primos menores o iguales que n siguiendo el procedimiento descripto. Para ello se seguirán
los siguientes pasos:

============================================================================================================ |#


; 1. Diseñar una función intervalo, que dados dos naturales a y b devuelva una lista con todos los números
; entre a y b.

; intervalo: Natural Natural -> Listof(Natural)

(check-expect (intervalo 2 5) (list 2 3 4 5))
(check-expect (intervalo 1 9) (list 1 2 3 4 5 6 7 8 9))
(check-expect (intervalo 1 1) (list 1))
(check-expect (intervalo 5 2) '())

(define (intervalo a b)
  (cond [(equal? a b) (list a)]
        [(< a b) (cons a (intervalo (add1 a) b))]
        [else '()]
      )
  )

; 2. Diseñar una función elimimar-multiplos, que dados un natural n y una lista l, elimina de l todos los
; múltiplos de n.

; eliminar-multiplos: Natural Listof(Natural) -> Listof(Natural)

(check-expect (eliminar-multiplos 2 (list 2 3 4 5 6 7 8 9 10))
              (list 3 5 7 9)
              )
(check-expect (eliminar-multiplos 3 (list 2 3 4 5 6 7 8 9 10))
              (list 2 4 5 7 8 10)
              )
(check-expect (eliminar-multiplos 5 (intervalo 1 20))
              (list 1 2 3 4 6 7 8 9 11 12 13 14 16 17 18 19)
              )

(define (eliminar-multiplos n l)
  (if (empty? l)
      l
      (if (zero? (modulo (first l) n))
          (eliminar-multiplos n (rest l))
          (cons (first l) (eliminar-multiplos n (rest l)))
          )
      )
  )

; 3. Diseñar una función eratostenes dada una lista, realiza el procedimiento de eratóstenes. Por ejemplo:

(check-expect (eratostenes (intervalo 2 10)) (list 2 3 5 7))
(check-expect (eratostenes empty) empty)

; eratostenes : Listof(Number) -> Listof(Number)

(define (eratostenes l)
  (if (empty? l)
      l
      (cons (first l)
            (eratostenes (eliminar-multiplos (first l) (rest l))))
      )
  )

; 4. Utilizando las funciones definidas anteriormente, diseñar una función criba-eratostenes, que dado un
; natural n mayor o igual a 2, devuelve la lista de todos los números primos hasta n.

(check-expect (criba-eratostenes 2) (list 2))
(check-expect (criba-eratostenes 10) (list 2 3 5 7))
(check-expect (criba-eratostenes 20) (list 2 3 5 7 11 13 17 19))

(define (criba-eratostenes n)
  (eratostenes (intervalo 2 n))
  )

; 5. Para terminar este ejercicio, se pide crear un archivo "primos.txt" que guarde la lista de primos hasta 10000.
; En el archivo, los valores deben aparecer uno por línea. Recuerde que el contenido de un archivo es siempre un
; string, y que las funciones write-file y number->string pueden ser de utilidad, entre otras.

; crear-string-lista : Listof(Number) -> String
; Genera un String con los números de la lista separados por saltos de línea

(check-expect (crear-string-lista (list 1 12 123)) "1\n12\n123\n")
(check-expect (crear-string-lista (list 1 1 1)) "1\n1\n1\n")

(define (crear-string-lista l)
  (if (empty? l)
      ""
      (string-append (number->string (first l)) "\n"
                     (crear-string-lista (rest l))
                     )
      )
  )

(write-file "primos.txt" (crear-string-lista (criba-eratostenes 10000)))