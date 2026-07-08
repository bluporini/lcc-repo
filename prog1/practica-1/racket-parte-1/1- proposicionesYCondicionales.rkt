;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-intermediate-reader.ss" "lang")((modname |1- proposicionesYCondicionales|) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
; -------------------------------------- ;
; Programación 1 - Práctica 1 - parte 1  ;
; Proposiciones y Condicionales          ;
; -------------------------------------- ;

 (require 2htdp/image)

; ======================================================================================================
; Ejercicio 1. Diremos que una imagen es angosta si su alto es mayor o igual a su ancho. Caso contrario
; diremos que es ancha. Defina una función que tome como argumento una imagen, y la clasifique en
; "Angosta" o "Ancha".
; ======================================================================================================

; angosta-ancha : Image -> String
; retorna "Angosta" o "Ancha" según el ancho de la imagen

(check-expect (angosta-ancha (empty-scene 160 90)) "Ancha")
(check-expect (angosta-ancha (empty-scene 90 160)) "Angosta")
(check-expect (angosta-ancha (empty-scene 160 160)) "Angosta")

(define (angosta-ancha im)
  (if (<= (image-width im) (image-height im))
      "Angosta"
      "Ancha"
      )
  )

; ======================================================================================================
; Ejercicio 2. Modifique el ejercicio anterior para que ahora clasifique las imágenes en "Angosta",
; "Ancha" o "Cuadrada" (si su alto es igual a su ancho).
; ======================================================================================================

; aac : Image -> String
; retorna "Angosta" o "Ancha" según el ancho de la imagen

(check-expect (aac (empty-scene 160 90)) "Ancha")
(check-expect (aac (empty-scene 90 160)) "Angosta")
(check-expect (aac (empty-scene 160 160)) "Cuadrada")

(define (aac im)
  (if (< (image-width im) (image-height im))
      "Angosta"
      (if (> (image-width im) (image-height im))
          "Ancha"
          "Cuadrada"
          )
      )
  )

; ======================================================================================================
; Ejercicio 3. Defina una función que dado tres números que representan la amplitud de los tres ángulos
; interiores de un triánguno, devuelva un string que nos indique si es equilátero, isósceles o escaleno.
; ======================================================================================================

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

; ======================================================================================================
; Ejercicio 4. Modifique el ejercicio anterior para que nos aparezca un mensaje de error en caso que los
; valores recibidos como argumento no correspondan a los ángulos de un triángulo. Ayuda: La suma de los
; ángulos interiores de un triángulo es 180°.
; ======================================================================================================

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
  (if (= (+ n1 n2 n3) 180)
      (tipoTriang n1 n2 n3)
      #false
      )
  )

; ======================================================================================================
; Ejercicio 5. La contracción en el consumo ha obligado a El lápiz curioso a extender sus ofertas. Al
; ingresar a la librería, se lee el siguiente cartel:

; Lápices, llevando 5 o más: 15% de descuento.

; Cuadernos, llevando 4 o más: 10% de descuento.

; Agregue al área de definiciones las siguientes líneas:

; (define PC 60)
; (define PL 8)

; Estos valores representan el precio unitario de los cuadernos y lápices respectivamente. Defina una
; función que, dados dos valores c y l, devuelva el monto a pagar si se compran c cuadernos y l lápices.
; Sería bueno que en la definición aparezcan las constantes PL y PC. Su función será más fácil de modificar
; si hay cambios de precios.
; ======================================================================================================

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

; ======================================================================================================
; Ejercicio 6. Luego de un tiempo, las cosas siguen difíciles para El lápiz curioso. Además del cartel
; del ejercicio anterior, se lee el siguiente:

; Llevando 10 o más unidades, 18% de descuento.

; Obviamente, si en una compra aplica más de una oferta, al cliente se le hace aquel descuento que más lo beneficie.

; Considere nuevamente la consigna del ejercicio anterior, pero modifique su función (o mejor, defina una
; nueva) para contemplar la nueva oferta.
; ======================================================================================================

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
  (if (>= (+ c l) 10)
      (* (montoPagar c l) 0.82)
      (montoPagar c l)
      )
  )

; ======================================================================================================
; Ejercicio 7. Redefina, usando if, la función pitagorica? de la Práctica 0.
; ======================================================================================================

; pitagorica? : Number Number Number -> Boolean
; Dados tres números, devuelve #true si estos forman un terna pitagórica. Caso contrario, devuelve #false.

(check-expect (pitagorica? 3 4 5) #true)
(check-expect (pitagorica? 3 4 4) #false)

(define (pitagorica? n1 n2 n3)
  (if (= (+ (sqr n1) (sqr n2)) (sqr n3))
      #true
      #false
      )
  )

; ======================================================================================================
; Ejercicio 8. Modifique el ejercicio anterior para que se genere un string en lugar de un booleano. En
; esta versión, esperamos que (pitagorica? 3 4 5) evalúe a "Los números 3, 4 y 5 forman una terna
; pitagórica." Ayuda: La función number->string puede resultar útil.
; ======================================================================================================

; pitaforicaString? : Number Number Number -> Boolean

(check-expect (pitagoricaString? 3 4 5) "Los números 3, 4 y 5 forman una terna pitagórica.")
(check-expect (pitagoricaString? 3 4 4) "Los números 3, 4 y 4 NO forman una terna pitagórica.")

(define (pitagoricaString? n1 n2 n3)
  (if (= (+ (sqr n1) (sqr n2)) (sqr n3))
      (string-append "Los números " (number->string n1) ", " (number->string n2) " y " (number->string n3)
                     " forman una terna pitagórica.")
      (string-append "Los números " (number->string n1) ", " (number->string n2) " y " (number->string n3)
                     " NO forman una terna pitagórica.")
      )
  )

; ======================================================================================================
; Ejercicio 9. Defina una función collatz que reciba un número natural n y devuelva n/2 si n es par,
; o 3*n+1 si n es impar.
; ======================================================================================================

; collatz : Number -> Number

(check-expect (collatz 2) 1)
(check-expect (collatz 8) 4)
(check-expect (collatz 3) 10)
(check-expect (collatz 1) 4)

(define (collatz n)
  (if (even? n)
      (/ n 2)
      (+ 1 (* 3 n))
      )
  )