;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-intermediate-reader.ss" "lang")((modname |2- Aplicando transformaciones a cada elemento de una lista|) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
; ------------------------------------------------------- ;
; Programación 1 - Práctica 5, parte 2 - Sección 2        ;
; Aplicando transformaciones a cada elemento de una lista ;
; ------------------------------------------------------- ;

(require 2htdp/image)
(require 2htdp/universe)

; Ejercicio 6. Diseñe la función raices, que dada una lista de números, devuelve una lista con las raíces
; cuadradas de sus elementos.

; raices : Listof(Number) -> Listof(Number)
; suponemos que la lista de entrada siempre tiene entradas positivas

(check-expect (raices '()) '())
(check-expect (raices (list 1 4 16 25)) (list 1 2 4 5))

(define (raices l)
  (map sqrt l)
  )

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-

; Ejercicio 7. Diseñe una función distancias que tome una lista de puntos del plano y devuelva una lista con
; la distancia al origen de cada uno.

; distanciaOrigen : Posn -> Number
; Retorna la distancia del punto dado en Posn al origen (make-posn 0 0)

(define (distanciaOrigen p)
  (sqrt (+ (expt (posn-x p) 2) (expt (posn-y p) 2)))
  )

; distancias : Listof(posn) -> listof(Number)

(check-expect (distancias (list (make-posn 3 4) (make-posn 0 4) (make-posn 12 5))) (list 5 4 13))
(check-expect (distancias '()) '())

(define (distancias l)
  (map distanciaOrigen l)
  )

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-

; Ejercicio 8. Diseñe una función anchos que tome una lista de imágenes y devuelva una lista con el ancho de cada una.

; anchos : ListofImage -> ListofNumber

(define (anchos l)
  (map image-width l)
  )

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-

; Ejercicio 9. Diseñe la función signos, que dada una lista de números, devuelve una lista con el resultado de
; aplicarle a cada elemento la función sgn2 definida en la práctica 1.

; sgn2 : Number -> Number

(define (sgn2 x) (cond [(< x 0) -1]
                       [(= x 0) 0]
                       [(> x 0) 1]))

; signos : Listof(Number) -> Listof(Number)

(check-expect (signos (list 1 2 3 -1 -2 4 -1 0 2 5)) (list 1 1 1 -1 -1 1 -1 0 1 1))
(check-expect (signos '()) '())

(define (signos l)
  (map sgn2 l)
  )

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-

; Ejercicio 10. Diseñe una función cuadrados que tome una lista de números y devuelva otra lista donde los elementos que aparezcan sean el cuadrado de los elementos de la lista original.

; cuadrados : ListofNumber -> ListofNumber

(check-expect (cuadrados (list 1 2 3 4 5 -1 -4)) (list 1 4 9 16 25 1 16))
(check-expect (cuadrados '()) '())

(define (cuadrados l)
  (map sqr l)
  )

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-

; Ejercicio 11. Diseñe una función longitudes que tome una lista de cadenas y devuelva una lista de números que corresponda con la longitud de cada cadena de la lista original.

; longitudes : ListofString -> ListofNumber

(check-expect (longitudes (list "a" "ab" "abcd" "12")) (list 1 2 4 2))
(check-expect (longitudes '()) '())

(define (longitudes l)
  (map string-length l)
  )

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-

; Ejercicio 12. Diseñe la función convertirFC, que convierte una lista de temperaturas medidas en Fahrenheit a una lista de temperaturas medidas en Celsius.

; convertirF->C: Number -> Number
; Convierte los grados °C en °F

(define (convertirF->C n)
  (/ (- n 32) 1.8)
  )

; convertirFC : ListofNumber -> ListofNumber

(check-expect (convertirFC (list 77 50 32)) (list 25 10 0))
(check-expect (convertirFC '()) '())

(define (convertirFC l)
  (map convertirF->C l)
  )

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-

