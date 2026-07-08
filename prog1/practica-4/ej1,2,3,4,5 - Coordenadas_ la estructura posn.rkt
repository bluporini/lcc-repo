;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-intermediate-reader.ss" "lang")((modname |Ej1,2,3,4 - Coordenadas_ la estructura posn|) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
; ------------------------------- ;
; Programación 1 - Práctica 4     ;
; Ejercicio 2, 3, 4, 5            ;
; Coordenadas: la estructura posn ;
; ------------------------------- ;

(require 2htdp/image)
(require 2htdp/universe)

#|
Ejercicio 2. Defina una función dist-origen que calcule la distancia al origen de un punto, representado por una estructura posn. Calcule el valor de las siguientes expresiones:
(dist-origen (make-posn (/ 6 2) 4))

(+ (dist-origen (make-posn 12 5)) 4)

|#

; dist-origen : Posn -> Number

(check-expect (dist-origen (make-posn 3 4)) 5)
(check-expect (dist-origen (make-posn -3 4)) 5)
(check-expect (dist-origen (make-posn 0 0)) 0)

(define (dist-origen p)
  (sqrt (+ (expt (posn-x p) 2)
           (expt (posn-y p) 2)))
  )

; ====================================================================================================

; Ejercicio 3. Diseñe una función simétrico, que dada una posición, nos devuelva su simétrica respecto del origen.

; simetrico : Posn -> Posn

(check-expect (simetrico (make-posn 1 2)) (make-posn -1 -2))
(check-expect (simetrico (make-posn 1 -2)) (make-posn -1 2))
(check-expect (simetrico (make-posn -1 2)) (make-posn 1 -2))
(check-expect (simetrico (make-posn 0 0)) (make-posn 0 0))

(define (simetrico p)
  (make-posn (* (posn-x p) -1) (* (posn-y p) -1))
  )

; ====================================================================================================

#|
Ejercicio 4. Diseñe una función distancia, que dado dos puntos en el plano calcule la distancia entre ellos. Extienda la definción para que, en caso que alguno de los argumentos no sea de tipo posn, muestre el mensaje "Tipos incorrectos para la función."
|#

; distancia : Posn Posn -> Number

(check-expect (distancia (make-posn 1 3) (make-posn 1 -1)) 4)
(check-expect (distancia (make-posn 1 0) (make-posn 1 0)) 0)
(check-expect (distancia (make-posn 1 -1) (make-posn 1 -1)) 0)
(check-expect (distancia (make-posn 1 3) "hola") "Tipos incorrectos para la función")

(define (distancia p q)
  (if (and (posn? p) (posn? q))
      (sqrt (+ (expt (- (posn-x p) (posn-x q)) 2)
               (expt (- (posn-y p) (posn-y q)) 2)))
      "Tipos incorrectos para la función"
      )
  )

; ====================================================================================================

#|
Ejercicio 5. Usando una estructura posn como estado, modifique el ejercicio 4 de la Práctica 3 para que el objeto pueda moverse tanto vertical como horizontalmente, respondiendo a las teclas de dirección habituales. El comportamiento respecto al mouse debe ser el siguiente: Cuando se presiona un botón, el objeto debe aparecer en la coordenada donde se produjo el evento.
|#


(define ALTO 300)  ; Alto de la escena
(define ANCHO 300) ; Ancho de la escena
(define DELTA 5)
(define ESCENA (empty-scene ANCHO ALTO))
(define RADIO 50)
(define ELEMENTO (circle RADIO "solid" "blue"))
(define ESTADO-INICIAL (make-posn (/ ALTO 2) (/ ALTO 2))) ; Estado inicial

; interpretar: Estado -> Imagen
; transforma el estado del sistema en una imagen a mostrar a través de la cláusola to-draw

(define (interpretar e)
  (place-image ELEMENTO (posn-x e) (posn-y e) ESCENA)
  )

; validar-estado: Number -> Number
; Dado un Estado (make-posn x y), si sus coordenadas están en el intervalo [RADIO, ALTO-RADIO] retorna Estado
; si la coordenada x es mayor a ANCHO-RADIO retorna (make-posn ANCHO-RADIO y),
; si la coordenadas x es menor a RADIO retorna (make-posn RADIO y),
; si la coordenada y es mayor a ALTO-RADIO retorna (make-posn x ALTO-RADIO),
; si la coordenadas y es menor a RADIO retorna (make-posn x RADIO),

(check-expect (validar-estado (make-posn -1 -1)) (make-posn RADIO RADIO))
(check-expect (validar-estado (make-posn 0 -1)) (make-posn RADIO RADIO))
(check-expect (validar-estado (make-posn ANCHO ALTO)) (make-posn (- ANCHO RADIO) (- ALTO RADIO)))
(check-expect (validar-estado (make-posn (/ ANCHO 2) (/ ALTO 2))) (make-posn (/ ANCHO 2) (/ ALTO 2)))

(define (validar-estado e)
  (cond [(> (posn-x e) (- ANCHO RADIO))
         (cond [(> (posn-y e) (- ALTO RADIO)) (make-posn (- ANCHO RADIO) (- ALTO RADIO))]
               [(< (posn-y e) RADIO) (make-posn (- ANCHO RADIO) RADIO)]
               [else (make-posn (- ANCHO RADIO) (posn-y e))])
         ]
        [(< (posn-x e) RADIO)
         (cond [(> (posn-y e) (- ALTO RADIO)) (make-posn RADIO (- ALTO RADIO))]
               [(< (posn-y e) RADIO) (make-posn RADIO RADIO)]
               [else (make-posn RADIO (posn-y e))])
         ]
        [else
         (cond [(> (posn-y e) (- ALTO RADIO)) (make-posn (posn-x e) (- ALTO RADIO))]
               [(< (posn-y e) RADIO) (make-posn (posn-x e) RADIO)]
               [else (make-posn (posn-x e) (posn-y e))])
         ]
        )
  )

; manejarTeclado: Estado String -> Estado
; Las teclas "up" y "dowm" suben o bajan el círucilo en el frame;
; la tecla "space" devuelve el estado inicial.

(check-expect (manejarTeclado (make-posn 100 60) "up") (make-posn 100 (- 60 DELTA)))
(check-expect (manejarTeclado (make-posn 100 60) "down") (make-posn 100 (+ 60 DELTA)))
(check-expect (manejarTeclado (make-posn 100 60) "right") (make-posn (+ 100 DELTA) 60))
(check-expect (manejarTeclado (make-posn 100 60) "left") (make-posn (- 100 DELTA) 60))
(check-expect (manejarTeclado (make-posn 100 60) " ") ESTADO-INICIAL)

(define (manejarTeclado e evento)
  (validar-estado (cond
                    [(key=? evento "up") (make-posn (posn-x e) (- (posn-y e) DELTA))]
                    [(key=? evento "down") (make-posn (posn-x e) (+ (posn-y e) DELTA))]
                    [(key=? evento "right") (make-posn (+ (posn-x e) DELTA) (posn-y e))]
                    [(key=? evento "left") (make-posn (- (posn-x e) DELTA) (posn-y e))]
                    [(key=? evento " ") ESTADO-INICIAL]
                    [else e])
                  )
  )


; big-bang

(big-bang ESTADO-INICIAL
  [to-draw interpretar]
  [on-key manejarTeclado]
  )
