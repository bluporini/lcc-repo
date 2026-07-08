;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-intermediate-reader.ss" "lang")((modname |Pract5.1.2 - Clasificando elementos de una lista|) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
; ------------------------------------------------------- ;
; Programación 1 - Práctica 5, parte 1 - Sección 2        ;
; Clasificando elementos de una lista                     ;
; ------------------------------------------------------- ;

(require 2htdp/image)
(require 2htdp/universe)

; Ejercicio 12. Diseñe la función pares, que dada una lista de números l, devuelve una lista con los números pares de l.

; pares : Listof(Number) -> Listof(Number)

(check-expect (pares (list 4 6 3 7 5 0)) (list 4 6 0))
(check-expect (pares '()) '())

(define (pares l)
  (cond [(empty? l) '()]
        [(cons? l) (if (even? (first l))
                       (cons (first l) (pares (rest l)))
                       (pares (rest l))
                       )]
        )
  )


; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-

; Ejercicio 13. Diseñe una función cortas que tome una lista de strings y devuelva una lista con aquellas palabras
; de longitud menor a 5.

; cortas : Listof(String) -> Listof(String)

(check-expect (cortas (list "Lista" "de" "palabras" "sin" "sentido")) (list "de" "sin"))
(check-expect (cortas (list "")) (list ""))
(check-expect (cortas '()) '())

(define (cortas l)
  (cond [(empty? l) '()]
        [(cons? l) (if (< (string-length (first l)) 5)
                       (cons (first l) (cortas (rest l)))
                       (cortas (rest l))
                       )]
        )
  )

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-

; Ejercicio 14. Diseñe la función mayores, que dada una lista de números l y un número n, devuelve una lista con
; aquellos elementos de l que son mayores a n.

; mayores : Listof(Number) Number -> Listof(Number)

(check-expect (mayores (list 1 2 3 4 5 6 7 8 -1 2 3 4 5) 4) (list 5 6 7 8 5))
(check-expect (mayores (list 1 2 3 4 5 6 7 8 -1 2 3 4 5) 8) '())
(check-expect (mayores '() 1) '())

(define (mayores l n)
  (if (empty? l)
      '()
      (if (> (first l) n)
          (cons (first l) (mayores (rest l) n))
          (mayores (rest l) n)
           )
      )
  )

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-

; Ejercicio 15. Diseñe una función cerca que tome una lista de puntos del plano (representados mediante estructuras posn),
; y devuelva la lista de aquellos puntos que están a distancia menor a MAX de origen, donde MAX es una constante de su
; programa.

; Variables globales

(define MAX 5)

; cerca : Listof(Posn) -> Listof(Posn)

(check-expect (cerca (list (make-posn 3 5) (make-posn 1 2) (make-posn 0 1) (make-posn 5 6)))
              (list (make-posn 1 2) (make-posn 0 1)))
(check-expect (cerca '()) '())

(define (cerca l)
  (cond [(empty? l) '()]
        [(cons? l) (if (< (sqrt (+ (expt (posn-x (first l)) 2)
                                   (expt (posn-y (first l)) 2)))
                          5)
                       (cons (first l) (cerca (rest l)))
                       (cerca (rest l))
                       )]
        )
  )

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-

; Ejercicio 16. Diseñe una función llamada positivos que tome una lista de números y se quede sólo con aquellos que
; son mayores a 0.

; postivios : Listof(Number) -> Listof(Number)

(check-expect (positivos (list -5 37 -23 0 12)) (list 37 12))
(check-expect (positivos '()) '())

(define (positivos l)
  (cond [(empty? l) '()]
        [(cons? l) (if (> (first l) 0)
                       (cons (first l) (positivos (rest l)))
                       (positivos (rest l))
                       )]
        )
  )

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-

; Ejercicio 17. Diseñe la función eliminar, que dada una lista de números l y un numero n, devuelve la lista que
; resulta de eliminar en l todas las ocurrencias de n.

; eliminar : Listof(Number) Number -> Listof(Number)

(check-expect (eliminar (list 1 2 3 2 7 6) 2) (list 1 3 7 6))
(check-expect (eliminar (list 1 2 3 2 7 6) 0) (list 1 2 3 2 7 6))

(define (eliminar l n)
  (cond [(empty? l) '()]
        [(cons? l) (if (= (first l) n)
                       (eliminar (rest l) n)
                       (cons (first l) (eliminar (rest l) n))
                       )]
        )
  )