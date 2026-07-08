;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-intermediate-reader.ss" "lang")((modname |Ej5 - Secuencia de colores|) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
; ---------------------------- ;
; Programación 1 - Práctica 3  ;
; Ejercicio 5                  ;
; Secuencia de colores         ;
; ---------------------------- ;

(require 2htdp/image)
(require 2htdp/universe)

#|
Este programa comienza con el fondo de color blanco y un círculo en el centro de la escena. A medida que pasen los ticks del reloj irá cambiando el color del círculo central. Pasará por los siguientes colores: amarillo, rojo, verde y azul, en el orden presentado.

El estado del sistema guardará el color del círculo central de la escena.

Defina constantes para representar el ancho y el alto de la escena, así como el color de fondo. Defina cualquier otra constante que considere necesaria (por ejemplo, el tamaño del círculo a dibujar).

La expresión big-bang deberá comportarse de manera tal que:

- El estado inicial del sistema sea: color amarillo.

- La función que responde a la cláusula to-draw debe dibujar el círculo del color indicado en el estado en el centro de la escena.

- Cada tick del reloj modifica el color guardado en el estado. Dicho estado debe respetar la siguiente secuencia: amarillo, rojo, verde, azul y vuelve a comenzar la secuencia pasando al amarillo.
|#

; Definimos estado inicial
(define INI "yellow")
(define ANCHO 300)
(define ALTO 300)

; Estado es un string que representa el color del círculo.
; Posibles estados:
; - "yellow"
; - "green"
; - "blue"
; - "red"

; interpretar: Estado -> Image
; dado un estado, devuelve la imagen de un círculo de radio n de color azul
(define
  (interpretar s)
  (place-image (circle 50 "solid" s) (/ ANCHO 2) (/ ALTO 2) (empty-scene ANCHO ALTO))
  )

; cambiar-color: Estado -> Estado
(define (cambiar-color s)
 (cond [(string=? s "yellow") "red"]
       [(string=? s "red") "green"]
       [(string=? s "green") "blue"]
       [(string=? s "blue") "yellow"]
       )
 )

;big-bang

(big-bang INI ; estado inicial del sistema
  [to-draw interpretar] ; dibuja en la pantalla el círculo en el estado actual
  [on-tick cambiar-color 1] ; cuando pasa un tick de reloj, la función cambiarTamaño se invoca para manejar el evento)
)
