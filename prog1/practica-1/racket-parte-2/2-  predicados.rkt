;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-intermediate-reader.ss" "lang")((modname |2-  predicados|) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
; ------------------------------------- ;
; Programación 1 - Práctica 1 - parte 2 ;
; Predicados                            ;
; --------------------------------------;

 (require 2htdp/image)

; =================================================================================
; Ejercicio 6. Muchas veces se identifica a los valores booleanos con los números 0
; (para #false) y 1 (para #true). Con esta identificación en mente, extienda la
; función signo para que pueda procesar booleanos.
; =================================================================================

; sgn2: Number -> Number
; Implementación de la funciín signo
(define (sgn2 x) (cond [(< x 0) -1]
                       [(= x 0) 0]
                       [(> x 0) 1]))

; boolean->number: Bool -> Number
; Retorna 1 si la entrada es #true y 0 si es #false

(check-expect (boolean->number #true) 1)
(check-expect (boolean->number #false) 0)

(define (boolean->number b)
  (if b 1 0)
  )

; sgn4 : Number|String|Bool -> Number
; Recibe un argumento de tipo Number, String o Bool y retorna -1, 0 o 1 según
; el signo del argumento.

(check-expect (sgn4 "2") 1)
(check-expect (sgn4 2) 1)
(check-expect (sgn4 #true) 1)
(check-expect (sgn4 "0") 0)
(check-expect (sgn4 0) 0)
(check-expect (sgn4 "-4") -1)
(check-expect (sgn4 -4) -1)
(check-expect (sgn4 #false) 0)

(define (sgn4 x) (cond [(number? x) (sgn2 x)]
                       [(string? x) (sgn2 (string->number x))]
                       [(boolean? x) (boolean->number x)]
                       )
  )

; =================================================================================
; Ejercicio 7. Las imágenes "Angostas" son negativas, mientras que las "Anchas" son
; positivas. Obviamente, las "Cuadradas" equivalen al 0 de los números. Extienda la
; función signo para soportar imágenes.
; =================================================================================

; boolean->number: Bool -> Number
; Retorna 1 si la entrada es ancha, -1 si es angosta y 0 si es cuadrada

(check-expect (image->number (empty-scene 160 90)) 1)
(check-expect (image->number (empty-scene 90 160)) -1)
(check-expect (image->number (empty-scene 160 160)) 0)

(define (image->number im)
  (cond [(> (image-width im) (image-height im)) 1]
        [(< (image-width im) (image-height im)) -1]
        [else 0]
        )
  )

; sgn5 : Number|String|Bool -> Number
; Recibe un argumento de tipo Number, String o Bool y retorna -1, 0 o 1 según
; el signo del argumento. En el caso de recibit imagenes, retorna -1 si es
; angosta, 1 si es ancha y 0 si es cuadrada.

(check-expect (sgn5 "2") 1)
(check-expect (sgn5 2) 1)
(check-expect (sgn5 #true) 1)
(check-expect (sgn5 "0") 0)
(check-expect (sgn5 0) 0)
(check-expect (sgn5 "-4") -1)
(check-expect (sgn5 -4) -1)
(check-expect (sgn5 #false) 0)
(check-expect (sgn5 (empty-scene 160 90)) 1)
(check-expect (sgn5 (empty-scene 90 160)) -1)
(check-expect (sgn5 (empty-scene 160 160)) 0)


(define (sgn5 x) (cond [(number? x) (sgn2 x)]
                       [(string? x) (sgn2 (string->number x))]
                       [(boolean? x) (boolean->number x)]
                       [(image? x) (image->number x)]
                       )
  )

; =================================================================================
; Ejercicio 8. Modifique la función definida en el ejecicio anterior para que, en
; caso de no recibir un número, booleano, imagen o string nos muestre el siguiente
; mensaje "Clase no soportada por la función.".

; Ayuda: Quizás sea interesante mirar la documentación de las expresiones cond,
; en particular lo referente a las cláusulas else.
; =================================================================================

; sgn6 : Any -> Number
; Recibe un argumento de tipo Number, String o Bool y retorna -1, 0 o 1 según
; el signo del argumento. En el caso de recibir imagenes, retorna -1 si es
; angosta, 1 si es ancha y 0 si es cuadrada. En caso contrario, retorna
; un mensaje de error.

(check-expect (sgn6 "2") 1)
(check-expect (sgn6 2) 1)
(check-expect (sgn6 #true) 1)
(check-expect (sgn6 "0") 0)
(check-expect (sgn6 0) 0)
(check-expect (sgn6 "-4") -1)
(check-expect (sgn6 -4) -1)
(check-expect (sgn6 #false) 0)
(check-expect (sgn6 (empty-scene 160 90)) 1)
(check-expect (sgn6 (empty-scene 90 160)) -1)
(check-expect (sgn6 (empty-scene 160 160)) 0)
(check-expect (sgn6 sqrt) "Clase no soportada por la función.")


(define (sgn6 x) (cond [(number? x) (sgn2 x)]
                       [(string? x) (sgn2 (string->number x))]
                       [(boolean? x) (boolean->number x)]
                       [(image? x) (image->number x)]
                       [else "Clase no soportada por la función."]
                       )
  )

; =================================================================================
; Ejercicio 9. Como última extensión, modifique la función para que imprima "La
; cadena no se puede convertir a un número", en caso que se procese un string para
; el que la función number->string no devuelva un número.
; =================================================================================

; sgn7 : Any -> Number
; Recibe un argumento de tipo Number, String o Bool y retorna -1, 0 o 1 según
; el signo del argumento. Si el String no es de tipo número, retorna error
; En el caso de recibir imagenes, retorna -1 si es angosta, 1 si es ancha y
; 0 si es cuadrada. En caso contrario, retorna un mensaje de error.

(check-expect (sgn7 "2") 1)
(check-expect (sgn7 2) 1)
(check-expect (sgn7 #true) 1)
(check-expect (sgn7 "0") 0)
(check-expect (sgn7 0) 0)
(check-expect (sgn7 "-4") -1)
(check-expect (sgn7 -4) -1)
(check-expect (sgn7 #false) 0)
(check-expect (sgn7 (empty-scene 160 90)) 1)
(check-expect (sgn7 (empty-scene 90 160)) -1)
(check-expect (sgn7 (empty-scene 160 160)) 0)
(check-expect (sgn7 sqrt) "Clase no soportada por la función.")
(check-expect (sgn7 "a2") "La cadena no se puede convertir a un número")


(define (sgn7 x) (cond [(number? x) (sgn2 x)]
                       [(string? x) (if (number? (string->number x))
                                        (sgn2 (string->number x))
                                        "La cadena no se puede convertir a un número")]
                       [(boolean? x) (boolean->number x)]
                       [(image? x) (image->number x)]
                       [else "Clase no soportada por la función."]
                       )
  )