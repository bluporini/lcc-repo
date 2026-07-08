;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-intermediate-reader.ss" "lang")((modname |1- Clasificando elementos de una lista|) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
; ---------------------------------------------------- ;
; Programación 1 - Práctica 5, parte 2 - Sección 5.2.1 ;
; ---------------------------------------------------- ;

(require 2htdp/image)
(require 2htdp/universe)

; Ejercicio 1. Resuelva los ejercicios de la sección ’Clasificando elementos de una lista’ de la Práctica 5, primera parte"] utilizando filter.


; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-

; Ejercicio 2. Diseñe una función pares que tome una lista de números l y devuelva una lista con los números pares de l.

; pares: List -> List
; Retorna una lista con los números pares de la lista original.

(check-expect (pares (list -1 -2 3 4 5 6 7 8)) (list -2 4 6 8))
(check-expect (pares (list 1 3 5 7)) '())

(define (pares l)
  (filter even? l)
  )

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-

; Ejercicio 3. Diseñe una función cortas que tome una lista de strings y devuelva una lista con aquellas palabras de longitud menor a 5.

; longitud5 : String -> Bool
; Determina si el String tiene longitud menor a 5.

(define (longitud5 s)
  (< (string-length s) 5)
  )

; cortas : List -> List
; Retorna una lista con los string de longitud menor a 5 de la lista original

(check-expect (cortas (list "1" "22" "333" "4444" "55555" "666666" "7777777" "88888888")) (list "1" "22" "333" "4444"))
(check-expect (cortas (list "666666" "7777777" "88888888")) '())

(define (cortas l)
  (filter longitud5 l)
  )

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-

; Ejercicio 4. Diseñe una función cerca que tome una lista de puntos del plano (representados mediante estructuras posn), y devuelva la lista de aquellos puntos que están a distancia menor a MAX, donde MAX es una constante de su programa.

; Constante global
(define MAX 5)

; dist-origen : posn -> Number
; función robada de Lucas

(define (dist-origen p)
  (sqrt (+ (sqr (posn-x p)) (sqr (posn-y p))))
  )

; condMax : posn -> Bool
; Retorna true si la estructura posn verifica que la distancia es menor a MAX

(define (condMax p)
  (< (dist-origen p) MAX)
  )

; cerca : List[posn] -> List[posn]
; completar

(check-expect (cerca (list (make-posn 3 5) (make-posn 1 2) (make-posn 0 1) (make-posn 5 6))) (list (make-posn 1 2) (make-posn 0 1)))

(define (cerca l)
  (filter condMax l)
  )

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-

; Ejercicio 5. Diseñe una función positivos que tome una lista de números y se quede sólo con aquellos que son mayores a 0.

; positivos : Listof(Number) -> Listof(Number)

(check-expect (positivos '()) '())
(check-expect (positivos (list -1 -1 -2)) '())
(check-expect (positivos (list 1 2 3 -1 -2 1 0)) (list 1 2 3 1))

(define (positivos l)
  (filter positive? l)
  )

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-

