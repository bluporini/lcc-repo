;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-intermediate-reader.ss" "lang")((modname Ej1) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
; ---------------------------- ;
; Programación 1 - Práctica 3  ;
; Ejercicio 1                  ;
; Expresiones big-bang         ;
; ---------------------------- ;

(require 2htdp/image)
(require 2htdp/universe)


; interpretar: Estado -> Image
; dado un estado, devuelve la imagen a mostrar por el programa
; (omitimos los ejemplos para facilitar la legibilidad)
(define
  (interpretar s)
  (place-image (circle 10 "solid" s) 100 100 (empty-scene 200 200))
  )

; manejarTeclado: Estado String -> Estado
(define
  (manejarTeclado s k) (cond [(key=? k "a") "blue"]
                             [(key=? k "r") "red"]
                             [(key=? k "v") "green"]
                             [(key=? k "n") "black"]
                             [(key=? k "b") "brown"]
                             [(key=? k "y") "yellow"]
                             [(key=? k "c") "cyan"]
                             [(key=? k "m") "magenta"]
                             [(key=? k "o") "orange"]
                             [(key=? k "w") "white"]
                             [(key=? k " ") INICIAL]
                             [else s])
  )

; variable global INICIAL
(define INICIAL "blue")

; Sentencia big-bang
(big-bang INICIAL
          [to-draw interpretar]
          [on-key manejarTeclado]
          )



