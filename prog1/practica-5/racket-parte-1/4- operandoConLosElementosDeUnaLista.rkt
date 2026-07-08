;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-intermediate-reader.ss" "lang")((modname |Pract5.1.4 - Operando con los elementos de una lista|) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
; ------------------------------------------------------- ;
; Programación 1 - Práctica 5, parte 1 - Sección 4        ;
; Operando con los elementos de una lista                 ;
; ------------------------------------------------------- ;

(require 2htdp/image)
(require 2htdp/universe)

; Ejercicio 25. Diseñe la función prod, que multiplica los elementos de una lista de números entre sí.
; Para la lista vacía, devuelve 1.

; prod : Listof(Number) -> Number

(check-expect (prod (list 1 2 3 4 5)) 120)
(check-expect (prod '()) 1)

(define (prod l)
  (cond [(empty? l) 1]
        [(cons? l) (* (first l) (prod (rest l)))]
        )
  )

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-

; Ejercicio 26. Diseñe la función pegar, que dada una lista de strings, devuelve el string que se obtiene de
; concatenar todos los elementos de la lista.

; pegar : Listof(String) -> String

(check-expect (pegar (list "Las " "lis" "tas " "son " "complicadas" ".")) "Las listas son complicadas.")
(check-expect (pegar '()) "")

(define (pegar l)
  (cond [(empty? l) ""]
        [(cons? l) (string-append (first l) (pegar (rest l)))]
        )
  )

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-

; Ejercicio 27. Diseñe la función maximo que devuelve el máximo de una lista de números naturales. Para la
; lista vacía, devuelve 0.

; maximo : Listof(Number) -> Number

(check-expect (maximo (list 23 543 325 0 75)) 543)
(check-expect (maximo '()) 0)

(define (maximo l)
  (cond [(empty? l) 0]
        [(cons? l) (max (first l) (maximo (rest l)))]
        )
  )

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-

; Ejercicio 28. Diseñe la función sumdist, que dada una lista de puntos del plano, devuelva la suma de sus
; distancias al origen.

; sumDist : Listof(Posn) -> Number

(check-expect (sumDist (list (make-posn 3 4) (make-posn 0 4) (make-posn 12 5))) 22)
(check-expect (sumDist '()) 0)

(define (sumDist l)
  (cond [(empty? l) 0]
        [(cons? l) (+ (sqrt (+ (expt (posn-x (first l)) 2)
                               (expt (posn-y (first l)) 2)))
                      (sumDist (rest l)))]
        )
  )

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-

; Ejercicio 29. Diseñe la función sumCuad, que dada una lista de números, devuelve la suma de sus cuadrados.
; Para la lista vacía, devuelve 0.

; sumCuad : Listof(Number) -> Number

(check-expect (sumCuad (list 1 2 3)) 14)
(check-expect (sumCuad '()) 0)

(define (sumCuad l)
  (cond [(empty? l) 0]
        [(cons? l) (+ (expt (first l) 2) (sumCuad (rest l)))]
        )
  )
