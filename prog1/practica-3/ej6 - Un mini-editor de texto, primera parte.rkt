;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-intermediate-reader.ss" "lang")((modname |Ej6 - Un mini-editor de texto, primera parte|) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
; -------------------------------------- ;
; Programación 1 - Práctica 3            ;
; Ejercicio 6                            ;
; Un mini-editor de texto, primera parte ;
; -------------------------------------- ;

(require 2htdp/image)
(require 2htdp/universe)

#|
Para este ejercicio, es necesario que se familiarice con la función text. Consulte la documentación y escriba algunos ejemplos. Además, en lugar de utizar la función place-image, utilizaremos place-image/align, que funciona levemente distinto. Además de leer la documentación, pruebe con la siguiente expresión:

(place-image/align (text "Arriba a la izquierda" 20 "indigo")
                   0 0 "left" "top" (empty-scene 800 60))
Con entender esta forma particular de usar la función alcanza. Se pide crear una expresión big-bang cuyo estado sea una cadena de caracteres, y que funcione de la siguiente forma:

- Inicialmente, esta cadena es ""

- La función asociada a la cláusuda to-draw debe imprimir la cadena en pantalla como una imagen, con fuente de 20 píxeles de alto, alineada a la izquierda y de color índigo, en una escena vacía de 800 por 60. Sugerencia: mire arriba.

- Cada vez que se presiona una letra o número, este caracter se agrega al estado actual.

- Por último, agregaremos a nuestro mini-editor la posibilidad de borrar caracteres con la tecla backspace. En caso de presionarla, el manejador del evento debe remover del estado el último caracter agregado. Es decir, el efecto obtenido es el mismo que en cualquier editor de texto. Ayuda: la tecla backspace se codifica mediante la cadena "\b".

Por ahora es suficiente con estas características para el editor. En prácticas siguientes iremos mejorándolo, hasta crear algo que pueda llamarse, sin avergonzarnos, editor de texto.

Observación: Si bien no es difícil ignorar las teclas que no representan letras o números, por ahora no tendremos en cuenta qué sucede al presionarlas. Si las presiona, aprecerá su código como una palabra.
|#

; -%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%-%

; definimos estados iniciales
(define INI "")
(define POS-X 0)
(define POS-Y 0)

;interpretar: Estado -> Image
; dado un string s, retorna una imagen que contiene el string como texto alineado a la izquierda respecto de la posición dada
(define (interpretar s)
 (place-image/align (text s 20 "indigo")
                   POS-X POS-Y "left" "top" (empty-scene 800 60))
 )

; agregar-caracter: Estado String -> Estado
; agregar-caracter recibe el estado actual y un caracter ingresado por teclado y lo agrega al final del estado.
(define (agregar-caracter s c)
  (cond [(string=? "\r" c) (string-append s "\n")]
        [(and  (= (string-length c) 1) (not (string=? "\b" c))) (string-append s c)]
        [(string=? "\b" c) (substring s 0 (- (string-length s) 1))]
        [else s])
  )


; big-bang
(big-bang INI
 [to-draw interpretar]
 [on-key agregar-caracter])