;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-intermediate-reader.ss" "lang")((modname |Ej8 - Imagenes como estado|) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
; --------------------------- ;
; Programación 1 - Práctica 3 ;
; Ejercicio 8                 ;
; Imágenes como estado        ;
; ----------------------------;

(require 2htdp/image)
(require 2htdp/universe)

#|
En este ejercicio agregaremos estrellas a un cielo vacío. El estado del sistema será una imagen, nuestro cielo, sobre la cual incorporaremos las estrellas que vayamos dibujando. Defina constantes para representar el color, el ancho y el alto de la escena, así como también el color y el tamaño de las estrellas. Genere una expresión big-bang tal que:

- El estado inicial del sistema sea FONDO (el cielo vacío).

- La función que responde a la cláusula to-draw dibuje el estado actual.

- Al clickear sobre el cielo, se dibuje una estrella donde se realizó el click, respetando el tamaño y el color definidos previamente.

- Puede suceder que una estrella no entre completamente en la escena. Modifique sus funciones para que ésto no ocurra, es decir que una estrella se grafique sólo si va a entrar completamente en el cielo. Caso contrario, la imagen no debe modificarse.

- Si se presiona backspace, todas las estrellas deben desaparecer, es decir, el cielo debe volver al estado inicial.

- Por último, modifique sus funciones para que el tamaño de las estrellas varíe de acuerdo a la posición donde se produjo el click, cuanto más a la izquierda sea, más pequeñas deben ser.
|#

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%

; El estado es una imagen (Image) que inicialmente es una escena vacía y luego va incorporando las estrellas.

; Variables globales
(define COLOR-ESCENA "blue")
(define ANCHO 800)
(define ALTO 600)
(define FONDO (empty-scene  ANCHO ALTO COLOR-ESCENA))  ; Estado inicial
(define COLOR-ESTRELLA "yellow")
(define TAMAÑO 50)
(define ESTRELLA (star TAMAÑO "solid" COLOR-ESTRELLA))


; interpretar : Estado Number Number -> Image
; Genera un Image a partir de un estado (Image).

(define (interpretar e)
  e
   )


; manejarMouse: Estado Number Number Event -> Estado
; Dado un Estado y dos coordenadas numéricas y un evento del mouse, agrega una estrella al Estado si
; las coordenadas generan una estrella que entre en la escena.

(define (manejarMouse e x y ev)
  (if (string=? ev "button-down")
      (if (and (< (+ (/ (image-width (star (* (/ x ANCHO) TAMAÑO) "solid" COLOR-ESTRELLA)) 2) x) ANCHO)
               (< (+ (/ (image-height (star (* (/ x ANCHO) TAMAÑO) "solid" COLOR-ESTRELLA)) 2) y) ALTO)
               (> (- y (/ (image-height (star (* (/ x ANCHO) TAMAÑO) "solid" COLOR-ESTRELLA)) 2)) 0)
               )
          (place-image (star (* (/ x ANCHO) TAMAÑO) "solid" COLOR-ESTRELLA) x y e)
          e)
      e
      )
  )

; manejarTeclado : Estado Event -> Estado
; Detecta si presionamos backspace y cambia el estado al estado inicial.

(define (manejarTeclado e k)
  (if (key=? k " ")
      FONDO
      e)
  )

; Sentencia big-bang
  
(big-bang FONDO
          [to-draw interpretar]
          [on-mouse manejarMouse]
          [on-key manejarTeclado]
          )

