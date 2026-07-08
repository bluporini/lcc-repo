;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-intermediate-reader.ss" "lang")((modname |Pract5.1.3 - Aplicando transformaciones a cada elemento de una lista|) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
; ------------------------------------------------------- ;
; Programación 1 - Práctica 5, parte 1 - Sección 3        ;
; Aplicando transformaciones a cada elemento de una lista ;
; ------------------------------------------------------- ;

(require 2htdp/image)
(require 2htdp/universe)

; Ejercicio 18. Diseñe la función raices, que dada una lista de números, devuelve una
; lista con las raíces cuadradas de sus elementos.

; raices : Listof(Number) -> Listof(Number)

(check-expect (raices (list 1 4 16 25 36)) (list 1 2 4 5 6))
(check-expect (raices '()) '())

(define (raices l)
  (if (empty? l)
      '()
      (cons (sqrt (first l)) (raices (rest l)))
      )
  )

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-

; Ejercicio 19. Diseñe la función distancias, que dada una lista de puntos del plano, devuelva una
; lista con la distancia al origen de cada uno.

; distancias : Listof(Posn) -> Listof(Number)

(check-expect (distancias (list (make-posn 3 4) (make-posn -3 4) (make-posn 0 0))) (list 5 5 0))
(check-expect (distancias (list (make-posn 3 4) (make-posn 0 4) (make-posn 12 5))) (list 5 4 13))
(check-expect (distancias '()) '())

(define (distancias l)
  (if (empty? l)
      '()
      (cons (sqrt (+ (expt (posn-x (first l)) 2)
                     (expt (posn-y (first l)) 2)))
            (distancias (rest l)))
      )
  )

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-

; Ejercicio 20. Diseñe la función anchos, que dada una lista de imágenes, devuelva una lista con el ancho de cada una.

; anchos : Listof(Image) -> Listof(Number)

(check-expect (anchos (list (circle 30 "solid" "red") (rectangle 10 30 "outline" "blue"))) (list 60 10))

(define (anchos l)
  (if (empty? l)
      '()
      (cons (image-width (first l)) (anchos (rest l)))
      )
  )

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-

; Ejercicio 21. Diseñe la función signos, que dada una lista de números, devuelve una lista con el resultado de
; aplicarle a cada elemento la función sgn2 definida en la Práctica 1, segunda parte.

; sgn2 : Number -> Number
(define (sgn2 x) (cond [(< x 0) -1]
                       [(= x 0) 0]
                       [(> x 0) 1]))

; signos : Listof(Number) -> Listof(Number)

(check-expect (signos (list 1 2 -1 -2 0 2 -3 6)) (list 1 1 -1 -1 0 1 -1 1))
(check-expect (signos (list 45 32 -23 0 12)) (list 1 1 -1 0 1))
(check-expect (signos '()) '())

(define (signos l)
  (if (empty? l)
      '()
      (cons (sgn2 (first l)) (signos (rest l)))
      )
  )

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-

; Ejercicio 22. Diseñe la función cuadrados, que dada una lista de números, devuelva la lista que resulta de elevar
; al cuadrado cada uno de los elementos de la lista original.

; cuadrados : Listof(Number) -> Listof(Number)

(check-expect (cuadrados (list 1 2 -1 -2 0 2 -3 6)) (list 1 4 1 4 0 4 9 36))
(check-expect (cuadrados (list 1 2 3)) (list 1 4 9))
(check-expect (cuadrados '()) '())

(define (cuadrados l)
  (if (empty? l)
      '()
      (cons (expt (first l) 2) (cuadrados (rest l)))
      )
  )

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-

; Ejercicio 23. Diseñe la función longitudes, que dada una lista de cadenas, devuelve la lista de sus longitudes
; (es decir, la cantidad de caracteres que contienen).

; longitudes : Listof(String) -> Listof(Number)

(check-expect (longitudes (list "abc" "2" "a1" "")) (list 3 1 2 0))
(check-expect (longitudes(list "hola" "cómo" "estás?")) (list 4 4 6))
(check-expect (longitudes '()) '())

(define (longitudes l)
  (if (empty? l)
      '()
      (cons (string-length (first l)) (longitudes (rest l)))
      )
  )

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-

; Ejercicio 24. Diseñe la función convertirFC, que dada una lista de temperaturas en grados Fahrenheit, devuelve
; esta lista de temperaturas convertidas en grados Celsius.

; convertirFC : Listof(Number) -> Listof(Number)

(check-expect (convertirFC (list 77 50 32)) (list 25 10 0))
(check-expect (convertirFC '()) '())

(define (convertirFC l)
  (if (empty? l)
      '()
      (cons (/ (- (first l) 32) 1.8) (convertirFC (rest l)))
      )
  )

