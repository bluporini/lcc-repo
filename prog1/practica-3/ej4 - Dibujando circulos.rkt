;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-intermediate-reader.ss" "lang")((modname |Ej4 - Dibujando circulos|) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
; ---------------------------- ;
; Programación 1 - Práctica 3  ;
; Ejercicio 4                  ;
; Dibujando círculos           ;
; ---------------------------- ;

(require 2htdp/image)
(require 2htdp/universe)

; Estado será un número natural

(define ALTO 300)  ;Alto de la escena
(define ANCHO 300) ;Ancho de la escena
(define DELTA 5)
(define ESCENA (empty-scene ANCHO ALTO))
(define RADIO 50)
(define ELEMENTO (circle RADIO "solid" "blue"))
(define ESTADO-INICIAL (/ ALTO 2))

; interpretar: Estado -> Imagen
; transforma el estado del sistema en una imagen a mostrar a través
; de la cláusola to-draw

(define (interpretar e) (place-image ELEMENTO
                                     (/ ANCHO 2) ; x
                                     e           ; y
                                     ESCENA)
  )

; validar-estado: Number -> Number
; Dado un estado Number si está en el intervalo [RADIO, ALTO-RADIO] retorna estado
; si estado es mayor a ALTO-RADIO retorna ALTO-RADIO,
; si estado es menor a RADIO retorna RADIO

(check-expect (validar-estado -1) RADIO)
(check-expect (validar-estado 0) RADIO)
(check-expect (validar-estado ALTO) (- ALTO RADIO))
(check-expect (validar-estado 10000) (- ALTO RADIO))

(define (validar-estado e)
  (cond [(< e RADIO) RADIO]
        [(> e (- ALTO RADIO))(- ALTO RADIO)]
        [else e])
  )

; manejarTeclado: Estado String -> Estado
; Las teclas "up" y "dowm" suben o bajan el círucilo en el frame;
; la tecla "space" devuelve el estado inicial.

(check-expect (manejarTeclado 100 "up") 95)
(check-expect (manejarTeclado 100 "down") 105)
(check-expect (manejarTeclado 100 " ") ESTADO-INICIAL)
(check-expect (manejarTeclado 100 "j") 100)

(define (manejarTeclado e s)
  (validar-estado (cond [(key=? s "up") (- e DELTA)]
        [(key=? s "down") (+ e DELTA)]
        [(key=? s " ") ESTADO-INICIAL]
        [else e]))
  )


; big-bang

(big-bang ESTADO-INICIAL
  [to-draw interpretar]
  [on-key manejarTeclado]
  )
