;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-intermediate-reader.ss" "lang")((modname |1-  condicionalesMultiples|) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
; ------------------------------------- ;
; Programación 1 - Práctica 1 - parte 2 ;
; Condicionales múltiples               ;
; --------------------------------------;

 (require 2htdp/image)

; ==============================================================================================
; Ejercicio 2. Rehaga, utilizando expresiones cond, los ejercicios 2, 4, 6 y 7 de la
; Práctica 1, 1ra parte - sección 1.3.
; ==============================================================================================

; aac : Image -> String
; retorna "Angosta" o "Ancha" según el ancho de la imagen

(check-expect (aac (empty-scene 160 90)) "Ancha")
(check-expect (aac (empty-scene 90 160)) "Angosta")
(check-expect (aac (empty-scene 160 160)) "Cuadrada")

(define (aac im)
  (cond [(< (image-width im) (image-height im)) "Angosta"]
        [(> (image-width im) (image-height im)) "Ancha"]
        [else "Cuadrada"]
        )
  )

; tipoTriang : Number Number Number -> String
; Dados tres números POSITIVOS que representan los lados de un triángulo,
; determina si es equilátero, isósceles o escaleno.


(check-expect (tipoTriang 30 60 90) "escaleno")
(check-expect (tipoTriang 120 30 30) "isósceles")
(check-expect (tipoTriang 30 30 120) "isósceles")
(check-expect (tipoTriang 30 120 30) "isósceles")
(check-expect (tipoTriang 60 60 60) "equilátero")

(define (tipoTriang n1 n2 n3)
  (if (= n1 n2)
      (if (= n2 n3)
          "equilátero"
          "isósceles"
          )
      (if (= n2 n3)
          "isósceles"
          (if (= n1 n3)
              "isósceles"
              "escaleno"
              )
          )
      )
  )

; tipoTriang2 : Number Number Number -> String
; Dados tres números POSITIVOS que representan los lados de un triángulo,
; determina si es equilátero, isósceles o escaleno. En caso de que los
; números no sumen 180, retorna #false

(check-expect (tipoTriang2 30 60 90) "escaleno")
(check-expect (tipoTriang2 120 30 30) "isósceles")
(check-expect (tipoTriang2 30 30 120) "isósceles")
(check-expect (tipoTriang2 30 120 30) "isósceles")
(check-expect (tipoTriang2 60 60 60) "equilátero")
(check-expect (tipoTriang2 6 60 60) #false)

(define (tipoTriang2 n1 n2 n3)
  (cond [(= (+ n1 n2 n3) 180) (tipoTriang n1 n2 n3)]
        [else #false]
        )
  )

; Variables globales

(define PC 60)
(define PL 8)

; montoPagar : Number Number -> Number
; dados dos valores c y l, devuelva el monto a pagar si se compran c cuadernos a precio PC y l lápices
; a precio PL. Se condieran los descuentos:
; 
; - Lápices, llevando 5 o más: 15% de descuento.
; - Cuadernos, llevando 4 o más: 10% de descuento.

(check-expect (montoPagar 1 1) 68)
(check-expect (montoPagar 1 0) 60)
(check-expect (montoPagar 0 1) 8)
(check-expect (montoPagar 5 1) 278)
(check-expect (montoPagar 1 4) 92)
(check-expect (montoPagar 5 4) 302)

(define (montoPagar c l)
  (if (< c 4)
      (if (< l 5)
          (+ (* c PC) (* l PL))
          (+ (* c PC) (* (* l PL) 0.85))
          )
      (if (< l 5)
          (+ (* (* c PC) 0.9) (* l PL))
          (+ (* (* c PC) 0.9) (* (* l PL) 0.85))
          )
      )
  )

; montoPagarDesc : Number Number -> Number
; dados dos valores c y l, devuelva el monto a pagar si se compran c cuadernos a precio PC y l lápices
; a precio PL. Se condieran los descuentos:
; 
; - Lápices, llevando 5 o más: 15% de descuento.
; - Cuadernos, llevando 4 o más: 10% de descuento.
;
; Si se llevan 10 o más unidades, realiza un descuento del 18% extra.

(check-expect (montoPagarDesc 1 1) 68)
(check-expect (montoPagarDesc 1 0) 60)
(check-expect (montoPagarDesc 0 1) 8)
(check-expect (montoPagarDesc 5 1) 278)
(check-expect (montoPagarDesc 1 4) 92)
(check-expect (montoPagarDesc 5 4) 302)

(define (montoPagarDesc c l)
  (cond [(>= (+ c l) 10) (* (montoPagar c l) 0.82)]
        [else (montoPagar c l)]
        )
  )

; pitagorica? : Number Number Number -> Boolean
; Dados tres números, devuelve #true si estos forman un terna pitagórica. Caso contrario, devuelve #false.

(check-expect (pitagorica? 3 4 5) #true)
(check-expect (pitagorica? 3 4 4) #false)

(define (pitagorica? n1 n2 n3)
  (cond [(= (+ (sqr n1) (sqr n2)) (sqr n3)) #true]
        [else #false]
      )
  )

; ==============================================================================================
; Ejercicio 3. Calcule el resultado de las expresiones (pitagorica? 3 5 6) y (pitagorica? 3 4 5).
; Atención: El resultado de la última expresión debe ser #true.
; ==============================================================================================

(check-expect (pitagorica? 3 5 6) #false)
(check-expect (pitagorica? 3 4 5) #true)

; ==============================================================================================
; Ejercicio 4. Hemos decidido hilar más fino en la clasificación de imágenes. Ahora diremos que
; una imagen es "Muy ancha" si su ancho es más que el doble que su alto. Del mismo modo, diremos
; que "Muy angosta" si su alto es más que el doble que su ancho. Defina una función, utilizando
; una expresión cond, que clasifique imágenes en alguna de las categorías "Muy ancha", "Ancha",
; "Cuadrada", "Angosta", "Muy angosta".

; Ayuda: Recuerde que el orden en que uno coloca las parejas es relevante ¿Qué condiciones le
; conviene poner primero?

; Piense en resolver el mismo problema utilizando sólo expresiones if.
; ==============================================================================================

; tamImagen: Image -> Str
; Clasifica las imágenes en alguna de las categorías "Muy ancha", "Ancha",
; "Cuadrada", "Angosta", "Muy angosta".

(check-expect (tamImagen (empty-scene 190 90)) "Muy ancha")
(check-expect (tamImagen (empty-scene 90 190)) "Muy angosta")
(check-expect (tamImagen (empty-scene 160 160)) "Cuadrada")
(check-expect (tamImagen (empty-scene 160 90)) "Ancha")
(check-expect (tamImagen (empty-scene 90 160)) "Angosta")
(check-expect (tamImagen (empty-scene 160 160)) "Cuadrada")

(define (tamImagen im)
  (cond [(> (image-width im) (* 2 (image-height im))) "Muy ancha"]
        [(> (image-width im) (image-height im)) "Ancha"]
        [(> (image-height im) (* 2 (image-width im))) "Muy angosta"]
        [(> (image-height im) (image-width im)) "Angosta"]
        [else "Cuadrada"]
        )
  )
