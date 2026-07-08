;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-intermediate-reader.ss" "lang")((modname |Ej9 - Mas dibujos|) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
; ---------------------------- ;
; Programación 1 - Práctica 3  ;
; Ejercicio 9                  ;
; Más dibujos                  ;
; ---------------------------- ;

#|
En este ejercicio dibujaremos un objeto sobre una escena. Los posibles objetos a dibujar son un círculo o un triángulo, y estos pueden ser de color azul o verde. Para representar el estado utilizaremos un string, con la convención de que la primera letra representa la figura a dibujar ("t" o "c"), y la segunda letra el color de la figura ("a" o "v").

Por lo tanto, si queremos dibujar un círculo azul, el estado que lo representa será "ca". Deténgase y piense ¿Cuántos estados hay? ¿Qué string representa a cada uno de ellos?

Defina constantes para representar el ancho y el alto de la escena, así como el color de fondo. Defina cualquier otra constante que considere necesaria. Por ejemplo, la dimensión del objeto a dibujar.

La expresión big-bang deberá comportarse de la siguiente forma:

1. El estado inicial representa un triángulo verde.

2. La función que responde a la cláusula to-draw debe dibujar la figura indicada en el estado en una posición aleatoria. No se preocupe si la figura no cabe íntegramente en la escena. Sin embargo, la coordenada del centro del objeto sí debe estar dentro de la escena.

3. Si se presiona la tecla "t", la figura a dibujar debe pasar a ser un triángulo, manteniendo el color actual. Al presionar la "c", la figura pasa a ser un círculo, también conservando su color. No se preocupe si el objeto se mueve al presionar una tecla, aunque no cambie la forma.

4. Cada 1 segundo la figura debe cambiar de color, alternando entre azul y verde.

Recuerde diseñar todas las funciones que defina, y que en aquellas funciones que devuelven imágenes puede omitir los casos de test si así lo desea.

|#

;--------------------------------------------------------------------------------------------

(require 2htdp/image)
(require 2htdp/universe)

; Estado del programa interactivo
; El estado del programa es de tipo String y representa una forma y un color de la figura
; según la siguiente asignación:
;    "ca" -> cirulo azul
;    "cv" -> circulo verde
;    "ta" -> triángulo azul
;    "tv" -> triángulo verde

; Variables globales

(define INI "ta")                              ; Estado inicial
(define TAM-FIGURA 20)                         ; Tamaño de la figura
(define ALTO 600)                              ; Alto de la escena
(define ANCHO 800)                             ; Ancho de la escena
(define EMPTY-SCENE (empty-scene ANCHO ALTO))  ; Escena vacía inicial

; generar-figura : Estado -> Estado
; Genera la figura según el estado de entrada.

(define (generar-figura e)
  (cond [(string=? (string-ith e 0) "t")
         (triangle (* 2 TAM-FIGURA) "solid" (obtener-color e))]
        [(string=? (string-ith e 0) "c")
         (circle TAM-FIGURA "solid" (obtener-color e))]
        [else (triangle 30 "solid" "black")]
        )
  )

; obtener-color : String -> String
; Retorna un String "a" (azul) o "v" (verde) según el color del estado de entrada

(check-expect (obtener-color "ta") "blue")
(check-expect (obtener-color "tv") "green")
(check-expect (obtener-color "ca") "blue")
(check-expect (obtener-color "cv") "green")

(define (obtener-color e)
  (cond [(string=? (string-ith e 1) "a") "blue"]
        [(string=? (string-ith e 1) "v") "green"]
        )
  )

; intepretar : String -> Image
; Dado un estado e, genera la figura en una escena blanco EMPTY-SCENE
; con centro aleatorio.

(define (interpretar e)
  (place-image (generar-figura e) (random (+ ANCHO 1)) (random (+ ALTO 1 )) EMPTY-SCENE)
  )

; manejar-teclado: String String -> String
; Cambia el estado según lo siguiente:
;  - la figura cambia a triánglo si se presiona "t",
;  - la figura cambia a círculo si se presiona "c",
;  - la figura cambia de color a verde si se presiona "v",
;  - la figura cambia de color azul si se presiona "a",
;  - retorna el estado de entrada si se presiona otra letra.

(check-expect (manejador-teclado "ta" "c") "ca")
(check-expect (manejador-teclado "tv" "a") "ta")
(check-expect (manejador-teclado "ca" "t") "ta")
(check-expect (manejador-teclado "ca" "v") "cv")

(define (manejador-teclado e t)
  (cond
    [(key=? t "t") (string-append "t" (substring e 1))]
    [(key=? t "c") (string-append "c" (substring e 1))]
    [(key=? t "a") (string-append (string-ith e 0) "a")]
    [(key=? t "v") (string-append (string-ith e 0) "v")]
    [else e]
    )
  )

; cambiar-color : String -> String
; Cambia el color de azul a verde, y de verde a azul según el estado de entrada.

(check-expect (manejador-tiempo "ta") "tv")
(check-expect (manejador-tiempo "tv") "ta")
(check-expect (manejador-tiempo "ca") "cv")
(check-expect (manejador-tiempo "cv") "ca")

 (define (manejador-tiempo e)
   (if (string=? (obtener-color e) "green")
       (string-append (string-ith e 0) "a")
       (string-append (string-ith e 0) "v")
       )
   )

; big-bang
;(big-bang INI
;  [to-draw interpretar]
;  [on-key manejar-teclado]
;  [on-tick manejador-tiempo 1])

; interactivo : String -> None
; Función interactiva para chequear los check-expect
(define (interactivo inicial)
  (big-bang inicial
    [to-draw interpretar]
    [on-key manejador-teclado]
    [on-tick manejador-tiempo 3]))

(interactivo INI)
