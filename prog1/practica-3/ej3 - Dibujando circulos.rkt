;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-intermediate-reader.ss" "lang")((modname |Ej3 - Dibujando circulos|) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
; ---------------------------- ;
; Programación 1 - Práctica 3  ;
; Ejercicio 3                  ;
; Dibujando círculos           :
; ---------------------------- ;

(require 2htdp/image)
(require 2htdp/universe)

#|
Asumiendo que ya realizó las actividades propuestas en el Ejercicio 2, se pide que realice las siguientes modificaciones: (Realice cada modificación de manera secuencial. Es decir, sobre el resultado de la primera, realice la segunda, y así sucesivamente.)

- Modifique la función incrementar para que incremente en 1 el estado actual sólo si el círculo resultante cabe completamente en la pantalla. En caso contrario, que devuelva 0 como nuevo estado.

- Modifique ahora la función pantalla de forma tal que cambie el color del círculo de acuerdo a la siguiente especificación:

   - Si n está entre 0 y 50, que sea de color amarillo,

   - Si n está entre 51 y 100, que sea de color rojo,

   - Si n es mayor a 100, que sea verde.

- Agregue un manejador de eventos para controlar el teclado, de acuerdo a las siguientes reglas:

   - Si la tecla presionada es un dígito d, entonces el nuevo estado debe ser 10*d,

   - Para cualquier otra tecla, deja el estado sin cambiar.

- Agregue una condición de terminación para que el programa finalice si el radio del círculo es mayor a 110 o menor a 10.
|#

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%

; =======
; ESTADO
; El estado del programa es el tamaño del círculo representado como Number
; =======

; interpretar : Number -> Image
; transforma el estado del sistema en una imagen a mostrar a través de la cláusula to-draw

(define (interpretar n)
  (cond [(< n 50) (place-image (circle n "solid" "yellow") 150 150 (empty-scene 300 300))]
        [(< n 100) (place-image (circle n "solid" "red") 150 150 (empty-scene 300 300))]
        [(>= n 100) (place-image (circle n "solid" "green") 150 150 (empty-scene 300 300))]
        )
  )

; decrementar : Number -> Number
; Devuelve el predecesor de un número positivo. Si el número es 0, devuelve 100.

(define (decrementar n)
  (if (= n 0)
      100
      (- n 1)
      )
  )

; incrementar : Number -> Number
; suma uno a su argumento
 (define (incrementar n)
   (if (< n 150)
       (+ n 1)
       0
       )
   )

; manejadorTeclado : Estado Eveneto -> Estado
; Si la tecla presionada es un dígito d, entonces el nuevo estado debe ser 10*d.
; Para cualquier otra tecla, deja el estado sin cambiar.

(define (manejadorTeclado e event)
  (if (string-numeric? event)
      (* (string->number event) 10)
      e
      )
  )

; terminar : Estado -> Boolean
; Condición de terminación para que el programa finalice si el radio del círculo es mayor a 110 o menor a 10.

(define (terminar e)
  (cond [(< e 10) #true]
        [(> e 110) #true]
        [else #false]
        )
  )

; Sentencia big-bang

(big-bang 100           ; estado inicial del sistema
  [to-draw interpretar]
  [on-tick incrementar]
  [on-key manejadorTeclado]
  [stop-when terminar])

