;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-intermediate-reader.ss" "lang")((modname |Ej2 - Dibujando circulos|) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
; ---------------------------- ;
; Programación 1 - Práctica 3  ;
; Ejercicio 2                  ;
; Dibujando círculos           ;
; ---------------------------- ;

(require 2htdp/image)
(require 2htdp/universe)

#|
Escriba un programa que dibuje un círculo color azul de radio 100 el cual vaya disminuyendo su tamaño con el paso del tiempo (es decir, con cada tick del reloj).

Observe que en este caso lo que cambia es el tamaño del círculo; esto será entonces el estado del programa.

Observe también, que dicho estado cambiará con el paso del tiempo; es decir, con los ticks del reloj, con lo cual se debe definir un manejador de eventos para la sentencia on-tick dentro de big-bang.

Para escribir el programa, escriba y complete las siguientes expresiones. Recuerde que el programa deberá ejecutarse habiendo elegido como lenguaje Estudiante principiante y habiendo incluido los paquetes 2htdp/image y 2htdp/universe.

1) Escriba y complete el siguiente controlador de pantalla.

; interpretar : Number -> Image
; transforma el estado del sistema en una imagen a mostrar a través
; de la cláusula to-draw
(define
   (interpretar n)
   (place-image (circle  ... COMPLETAR ...) 150 150 (empty-scene 300 300)))

2) Con cada tick del reloj el círculo debe decrementar su tamaño; esto es, modificar su estado.

Escriba y complete el siguiente manejador de reloj de modo tal que devuelva el predecesor de un número positivo y si el número es 0 devuelva 100.

; decrementar : Number -> Number
; Devuelve el predecesor de un número positivo.
; Si el número es 0, devuelve 100. 
  (define (decrementar n) ...COMPLETAR...)

3) Escriba la siguiente sentencia big-bang que vinculará los eventos con sus correspondientes manejadores y complete el estado inicial.

(big-bang ...COMPLETAR...                 ; estado inicial del sistema
          [to-draw pantalla]
          [on-tick decrementar])

4) Ejecute el programa y vea qué sucede.

5) Escriba la siguiente función incrementar y utilícela como el manejardor de eventos de reloj.

; incrementar : Number -> Number
; suma uno a su argumento
 (define (incrementar n) (+ n 1))
Ejecute el programa y vea qué sucede.

6) Invente tres preguntas del estilo "¿Qué pasa si ...?" e implemente las respuestas en DrRacket .

Por ejemplo: "¿Qué pasa si hago que decrementar reste uno siempre, incluso si su argumento es 0?"
|#

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%

; =======
; ESTADO
; El estado del programa es el tamaño del círculo representado como Number
; =======

; interpretar : Number -> Image
; transforma el estado del sistema en una imagen a mostrar a través de la cláusula to-draw

(define (interpretar n)
  (place-image (circle n "solid" "blue") 150 150 (empty-scene 300 300))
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
   (+ n 1)
   )

; Sentencia big-bang

(big-bang 100                     ; estado inicial del sistema
          [to-draw interpretar]
          [on-tick decrementar])