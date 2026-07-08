;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-intermediate-reader.ss" "lang")((modname |3- Definiciones locales|) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
; ------------------------------------------------------- ;
; Programación 1 - Práctica 5, parte 2 - Sección 2        ;
; Definiciones locales                                    ;
; ------------------------------------------------------- ;

; Ejercicio 18. Diseñe una función mayores, que dada una lista de números y un número m, devuelve la lista de todos los números mayores a m.

; mayores : Listof(Number) Number -> Listof(Number)

(check-expect (mayores (list -5 0 8 5 6 2) 5) (list 8 6))
(check-expect (mayores '() 5) '())

(define (mayores l m)
  (local (; mayor-m?: Number -> Boolean
          ; Determina si un número n es mayor a m
          (define (mayor-m? n) (< m n)))
    (filter mayor-m? l)
    )
  )

; ===============================================================================================================

; Ejercicio 19. Diseñe una función largas, que dada una lista de strings y un número m, devuelve la lista de todas las strings de largo mayor a m.

; largas : Listof(String) Number -> Listof(String)

(check-expect (largas (list "Hola" "estudiantes" "de" "LCC" "Rosario") 4) (list "estudiantes" "Rosario"))
(check-expect (largas '() 5) '())

(define (largas l m)
  (local (; mayor-m?: Number -> Boolean
          ; Determina si un String s es mayor a m
          (define (mayor-m? s) (< m (string-length s))))
    (filter mayor-m? l)
    )
  )

; ===============================================================================================================

; Ejercicio 20. Diseñe una función lejos, que dada una lista de puntos en el plano (representados mediante estructuras posn) y un número m, devuelve la lista de puntos que están a distancia mayor a m del origen.

; lejos : Listof(Posn) Number -> Listof(Posn)

(check-expect (lejos (list (make-posn 3 5) (make-posn 1 2) (make-posn 0 1) (make-posn 5 6)) 4)
              (list (make-posn 3 5) (make-posn 5 6)))
(check-expect (largas '() 5) '())

(define (lejos l m)
  (local (; mayor-m?: Number -> Boolean
          ; Determina si un Posn p tiene dsitancia mayor a m al origen
          (define (mayor-m? p) (< m (sqrt (+ (sqr (posn-x p))
                                             (sqr (posn-y p))))))
          )
    (filter mayor-m? l)
    )
  )

; ===============================================================================================================

; Ejercicio 21. Diseñe una función sumar, que dada una lista de números y un número m, devuelve la lista que resulta de sumar m a cada uno de los elementos de la lista.

; sumar : Listof(Number) Number -> Listof(Number)

(check-expect (sumar (list 5 3 -4) 10) (list 15 13 6))
(check-expect (sumar '() 5) '())

(define (sumar l m)
  (local (; sumar-m: Number -> Number
          ; Suma m a un número n
          (define (sumar-m n) (+ m n))
          )
    (map sumar-m l)
    )
  )

; ===============================================================================================================

; Ejercicio 22. Diseñe una función elevar, que dada una lista de números y un número m, devuelve la lista que resulta de elevar a la m a cada uno de los elementos de la lista.

; elevar : Listof(Number) Number -> Listof(Number)

(check-expect (elevar (list 3 0 2 1) 3) (list 27 0 8 1))
(check-expect (elevar '() 5) '())

(define (elevar l m)
  (local (; elevar-m: Number -> Number
          ; Calcula n elevado a la m
          (define (elevar-m n) (expt n m))
          )
    (map elevar-m l)
    )
  )