;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-intermediate-reader.ss" "lang")((modname |Ej8 - Mas estados|) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
; ---------------------------- ;
; Programación 1 - Práctica 4  ;
; Ejercicio 8                  ;
; Más estados                  ;
; ---------------------------- ;

#|
Considere la siguiente definición de una estructura para nuestro editor de texto:

(define-struct Texto [s color tam])
; Texto es (String, Color, Number)
; Intepretación: El primer elemento es la cadena a mostarse, mientras que el segundo
; y el tercero determinan el color y tamaño de la fuente en píxeles respectivamente.

Modifique el ejercicio del editor de textos de acuerdo a lo siguiente:

- La cadena se muestra con el color y tamaño que determina el estado actual. Decida usted qué color y tamaño serán el inicial.

- Como en la práctica anterior, cada vez que se presiona una letra o número este debe agregarse a la cadena que se está mostrando. El comportamiento para la tecla "backspace" debe mantenerse.

- Elija 6 colores de su preferencia, y modifique su programa para que al presionar las teclas "f1", "f2", ..., "f6", el color del texto cambie a estos colores.

- Al presionar la tecla "up", la fuente debe incrementarse, mientras que al presionar la tecla "down", la fuente debe achicarse (siempre que sea posible).
|#

; ===========================================================================================================

(require 2htdp/image)
(require 2htdp/universe)

(define-struct Texto [s color tam])
; Texto es (String, Color, Number)
; Intepretación: El primer elemento es la cadena a mostarse, mientras que el segundo
; y el tercero determinan el color y tamaño de la fuente en píxeles respectivamente.

; Variables globales

(define INICIAL (make-Texto "" "black" 12)) ; Estado inicial
(define ANCHO 1200)
(define LARGO 400)
(define FONDO (empty-scene ANCHO LARGO))       ; Fondo blanco fijo

; interpretar : Estado -> Image
; Imprime en pantalla el texto sobre un fondo blanco con las espeicifcaciones deinidas por
; el Estado

(define (interpretar e)
  (place-image (text (Texto-s e) (Texto-tam e) (Texto-color e)) (/ ANCHO 2) (/ LARGO 2) FONDO)
  )

; manejadorTeclado : Estado Evento -> Estado
; Según el evento producido por el teclado realiza:
; up -> incrementa el tamaño de la letra en una unidad
; down -> decrementa el tamaño de la letra en una unidad
; F1 -> cambia el color a rojo
; F2 -> cambia el color a azul
; F3 -> cambia el color a amarillo
; F4 -> cambia el color a verde
; F5 -> cambia el color a naranja
; F6 -> cambia el color a negro
; a-z, A-Z, 1-9, " " -> agrega a la cadena este caracter

(define (manejadorTeclado e evento)
  (cond [(key=? "f1" evento) (make-Texto (Texto-s e) "red" (Texto-tam e))]
        [(key=? "f2" evento) (make-Texto (Texto-s e) "blue" (Texto-tam e))]
        [(key=? "f3" evento) (make-Texto (Texto-s e) "yellow" (Texto-tam e))]
        [(key=? "f4" evento) (make-Texto (Texto-s e) "green" (Texto-tam e))]
        [(key=? "f5" evento) (make-Texto (Texto-s e) "orange" (Texto-tam e))]
        [(key=? "f6" evento) (make-Texto (Texto-s e) "black" (Texto-tam e))]
        [(key=? "up" evento) (make-Texto (Texto-s e) (Texto-color e) (min (+ (Texto-tam e) 1) 72))]
        [(key=? "down" evento) (make-Texto (Texto-s e) (Texto-color e) (max (- (Texto-tam e) 1) 1))]
        [(or (and (= (string-length evento) 1) (char-alphabetic? (string-ref evento 0)))
             (and (= (string-length evento) 1) (char-numeric? (string-ref evento 0)))
             (key=? evento " "))
         (make-Texto (string-append (Texto-s e) evento) (Texto-color e) (Texto-tam e))]
        [else e]
        )
  )

; Sentencia big-bang

(big-bang INICIAL
  [to-draw interpretar]
  [on-key manejadorTeclado]
  )