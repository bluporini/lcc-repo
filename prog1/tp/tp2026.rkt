;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-intermediate-reader.ss" "lang")((modname tp2026) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
;---------------------------------------------
; Trabajo Práctico de Programación I (2026)
;---------------------------------------------

;=============================================

; Plantilla

(require racket/bool)

; Representación de datos.
; Representamos mensajes o bloques de información con listas de ceros y unos.

; Constantes para casos de prueba
(define MENSAJE1 (list 0 0 1 1 0 0 0 1 1 1 0))
(define MENSAJE2 (list 1 0 1 0 0 1 0 1 0 0 1))
(define MENSAJE3 (list 1 0 1 0 0 1 0 1 0 0 0))

; -- Esta función es parte de la plantilla dada --
; n-bits-redundancia: Number -> Number
; n-bits-redundancia recibe el largo de un mensaje y calcula
; la cantidad de bits de paridad que se requieren para cubrir
; el mensaje completo según la técnica de corrección de Hamming
(check-expect (n-bits-redundancia 1) 2)
(check-expect (n-bits-redundancia 4) 3)
(check-expect (n-bits-redundancia 11) 4)
(check-expect (n-bits-redundancia 13) 5)
(check-expect (n-bits-redundancia 26) 5)
(check-expect (n-bits-redundancia 27) 6)
(define (n-bits-redundancia n)
  (local [(define aprox (inexact->exact (ceiling (/ (log (+ n 1)) (log 2)))))]
    (if (>= (expt 2 aprox) (+ n aprox 1))
        aprox
        (+ aprox 1))))

; -- Esta función es parte de la plantilla dada --
; tamaño-bloque: Number -> Number
; tamaño-bloque recibe el largo de un mensaje y devuelve
; el tamaño de bloque que se requiere para agregarle bits
; de corrección de Hamming
(define (tamaño-bloque largo-mensaje)
  (+ largo-mensaje (n-bits-redundancia largo-mensaje) 1))

; -- Esta función es parte de la plantilla dada --
; posiciones: Number -> List(Number)
; posiciones recibe un número y devuelve una lista con números
; del 0 al n sin incluir.
(define (posiciones n)
    (range 0 n 1))

; -- Esta función es parte de la plantilla dada --
; bloque-a-bits-redundancia: Number -> Number
; bloque-a-bits-redundancia recibe el tamaño de un bloque
; con corrección de Hamming y devuelve la cantidad de bits
; de paridad que se necesitan para cubrirlo
(define (bloque-a-bits-redundancia n)
  (inexact->exact (+ 1 (ceiling (/ (log n) (log 2)))))
  )
; La modifiqué, porque si no podía dar irracional, y tampoco daba siempre el más cercano con parte entera

(define-struct Par [p s])
; Par es un (Any, Any)
; p es la primera componente del par
; s es la segunda componente del par

;=============================================



;=============================================
; 2 Bits de paridad

; Ejercicio 1. Diseñe una función que dada una lista de ceros y unos (un mensaje) devuelva un 1 si la cantidad de unos en la lista es impar y 0 en caso contrario.
;=============================================

; sumarUnos : Listof(Number) -> Number
; Retorna la cantidad de elementos iguales a 1 de la lista

(check-expect (sumarUnos (list 1 2 3 4 5 1 3 1 6 6 1 2 1 -1 0 1)) 6)
(check-expect (sumarUnos (list 1 1 0 0 1 0)) 3)
(check-expect (sumarUnos (list 1 0 0 0 1 0)) 2)
(check-expect (sumarUnos (list 0 0 0 0 0 0)) 0)
(check-expect (sumarUnos empty) 0)

(define (sumarUnos l)
  (cond [(empty? l) 0]
        [(= (first l) 1) (+ 1 (sumarUnos (rest l)))]
        [else (sumarUnos (rest l))]
    )
  )

; paridad : Listof(Number) -> Number
; Dada una lista de ceros y unos, retorna 1 si la cantidad de unos en la lista es impar y 0 en caso contrario.

(check-expect (paridad (list 1 1 0 0 1 0)) 1)
(check-expect (paridad (list 1 0 0 0 1 0)) 0)
(check-expect (paridad (list 0 0 0 0 0 0 0 0 0 0 0 0)) 0)
(check-expect (paridad (list 1 1 1 1 1 1 1 1 1 1 1 1)) 0)
(check-expect (paridad (list 1 1 1 1 1 1 1 1 1 1 1)) 1)
(check-expect (paridad '()) 0)

(define (paridad l)
  (modulo (sumarUnos l) 2)
  )


;=============================================
; 3 Códigos de Hamming

; Ejercicio 2. Diseñe una función natural->binario que dado un número natural n devuelva una lista de ceros y unos que represente n en binario comenzando desde la cifra menos significativa.
;=============================================

; natural->binario: Natural -> Listof(Natural)
; Retorna la representación del número natural en binario comenzando desde la cifra menos significativa.

(check-expect (natural->binario 0) (list 0))
(check-expect (natural->binario 3) (list 1 1))
(check-expect (natural->binario 5) (list 1 0 1))
(check-expect (natural->binario 6) (list 0 1 1))
(check-expect (natural->binario 34) (list 0 1 0 0 0 1))
(check-expect (natural->binario 64) (list 0 0 0 0 0 0 1))

(define (natural->binario n)
  (cond [(zero? n) (list 0)] ; Caso base para el número cero
        [(= (quotient n 2) 1) (list (modulo n 2) 1)] ; Caso base para n distinto de cero
        [else (cons (modulo n 2) (natural->binario (quotient n 2)))]
      )
  )

;=============================================
; Ejercicio 3. Diseñe una función binario->natural que dada una lista de ceros y unos que representan un número en binario desde la cifra menos significativa devuelva el número natural equivalente.
;=============================================

; dosXmasY: Number Number -> Number
; Implementación de la función f(x,y) = x+2y. Será utilizada en binario->natural para multiplicar cada elemento en una posición i de una lista de números por 2^i.
(define (dosXmasY x y)
  (+ x (* 2 y))
  )

; binario->natural: Listof(Natural) -> Natural
; Dada una lista que representa a un natural en binario comenzando desde la cifra menos significativa, retorna ese número en decimal.

(check-expect (binario->natural (list 0)) 0)
(check-expect (binario->natural (list 1 1)) 3)
(check-expect (binario->natural (list 1 0 1)) 5)
(check-expect (binario->natural (list 0 1 1)) 6)
(check-expect (binario->natural (list 0 1 0 0 0 1)) 34)
(check-expect (binario->natural (list 0 0 0 0 0 0 1)) 64)

(define (binario->natural l)
  (foldr dosXmasY 0 l) ; El valor en la posición k se multiplica por 2 k veces (es decir, por 2^k)
  )

;=============================================
; Ejercicio 4. Diseñe una función uno-en-pos? que dada una lista de ceros y unos que representan un número binario desde la cifra menos significativa y un número natural p determine si hay un uno en la posición p.
;=============================================

; uno-en-pos?: Listof(Natural) Natural -> Boolean
; Dada una lista de ceros y unos que representan un número binario desde la cifra menos significativa y un número natural p determine si hay un uno en la posición p.

(check-expect (uno-en-pos? (list 1 0 0) 0) #true)
(check-expect (uno-en-pos? (list 0 1 0) 1) #true)
(check-expect (uno-en-pos? (list 0 0 1) 2) #true)
(check-expect (uno-en-pos? (list 1 1 1) 3) #false)
(check-expect (uno-en-pos? (list 1 1 1) 100) #false)

(define (uno-en-pos? l p)
  (cond [(empty? l) #false]
        [(zero? p) (= (first l) 1)]
        [else (uno-en-pos? (rest l) (sub1 p))]
        )
  )

;=============================================
; Ejercicio 5. Diseñe una función obtener-grupos que dado el tamaño de bloque de un mensaje con corrección Hamming devuelve una lista de listas de números donde cada lista contiene el conjunto de posiciones asociadas a un bit de paridad. Cada bit de paridad está en su grupo asociado.
;=============================================

; posicionesBit: Natural Natural -> Listof(Natural)
; Dado dos naturales n y p, devuelve la lista de valores del intervalo natural [0 .. n-1] cuyas representaciones en binario tienen un 1 en la posición p

(check-expect (posicionesBit 4 0) (list 1 3))
(check-expect (posicionesBit 5 1) (list 2 3))
(check-expect (posicionesBit 5 4) empty)
(check-expect (posicionesBit 8 2) (list 4 5 6 7))

(define (posicionesBit n p)
  (local (
          (define (uno-en-pos-local? l)
            (uno-en-pos? l p))
          )
    (map binario->natural (filter uno-en-pos-local? (map natural->binario (posiciones n))))
    )
  )

; lista-posicionesBit: Natural Natural -> Listof(Listof(Natural))
; Dado dos naturales n y m, devuelve una lista con listas correspondientes a los valores del intervalo natural [0 .. n-1] cuyas representaciones en binario tienen un 1 en las posiciones 0, 1, 2, ..., m

(check-expect (lista-posicionesBit 16 0)
              (list (list 1 3 5 7 9 11 13 15))
              )
(check-expect (lista-posicionesBit 16 1)
              (list (list 1 3 5 7 9 11 13 15)
                    (list 2 3 6 7 10 11 14 15))
              )
(check-expect (lista-posicionesBit 16 2)
              (list (list 1 3 5 7 9 11 13 15)
                    (list 2 3 6 7 10 11 14 15)
                    (list 4 5 6 7 12 13 14 15))
              )
(check-expect (lista-posicionesBit 16 3)
              (list (list 1 3 5 7 9 11 13 15)
                    (list 2 3 6 7 10 11 14 15)
                    (list 4 5 6 7 12 13 14 15)
                    (list 8 9 10 11 12 13 14 15))
              )
(check-expect (lista-posicionesBit 16 4)
              (list (list 1 3 5 7 9 11 13 15)
                    (list 2 3 6 7 10 11 14 15)
                    (list 4 5 6 7 12 13 14 15)
                    (list 8 9 10 11 12 13 14 15)
                    empty) ; El empty corresponde al caso m=4 (ningún binario menor a 16 tiene un 1 en la posición 4)
              )

(define (lista-posicionesBit n m)
  (cond [(zero? m) (list (posicionesBit n 0))]
        [else (append (lista-posicionesBit n (sub1 m)) (list (posicionesBit n m)))]
        )
  )

; obtener-grupos: Natural -> Listof(Listof(Natural))
; Dado el tamaño de bloque de un mensaje con  corrección Hamming devuelve una lista de listas de números donde cada lista contiene el conjunto  de posiciones asociadas a un bit de paridad. Cada bit de paridad está en su grupo asociado.

(check-expect (obtener-grupos 16)
              (list (list 1 3 5 7 9 11 13 15) ; posiciones asociadas al bit de paridad en 1
                    (list 2 3 6 7 10 11 14 15) ; posiciones asociadas al bit de paridad en 2
                    (list 4 5 6 7 12 13 14 15) ; posiciones asociadas al bit de paridad en 4
                    (list 8 9 10 11 12 13 14 15))) ; posiciones asociadas al bit de paridad en 8

(define (obtener-grupos n)
  (lista-posicionesBit n (- (bloque-a-bits-redundancia n) 2)) ; Restamos 2 a la cantidad de bits de paridad dados por bloque-a-bits-redundancia porque comenzamos desde la posición cero y además el bit 0 no se cuenta en este proceso
  )


;=============================================
; 4 Detección y corrección de errores con códigos de Hamming

; Ejercicio 6. Diseñe una función valores-en-posiciones que recibe una lista de valores lv y una lista de posiciones ln y devuelve una lista con los elementos de lv que están en las posiciones de ln.
;=============================================

; valores-en-posiciones: Listof(Natural) Listof(Natural) -> Listof(Natural)
; Recibe una lista de valores lv y una lista de posiciones ln (asumimos que están ordenadas de menor a mayor) y devuelve una lista con los elementos de lv que están en las posiciones de ln.

(check-expect (valores-en-posiciones (list 12 21 34 47) empty) empty)
(check-expect (valores-en-posiciones (list 12 21 34 47) (list 0 1 2)) (list 12 21 34))
(check-expect (valores-en-posiciones empty (list 0 1 2)) empty)
(check-expect (valores-en-posiciones (list "a" "b" "c") empty) empty)
(check-expect (valores-en-posiciones (list 1 "d" #true) (list 0 1 3 5)) (list 1 "d"))

(define (valores-en-posiciones lv ln)
  (cond [(or (empty? lv) (empty? ln)) empty]
        [(zero? (first ln)) (cons (first lv) (valores-en-posiciones (rest lv) (rest (map sub1 ln))))]
        [else (valores-en-posiciones (rest lv) (map sub1 ln))]
        )
  )

;=============================================
; Ejercicio 7. Diseñe un predicado es-potencia-de-dos? que recibe un número y devuelve #true si es potencia de dos o 0, y #false en otro caso.
;=============================================

; es-potencia-de-dos? : Natural -> Boolean
; recibe un número y devuelve #true si es potencia de dos o 0, y #false en otro caso.

(check-expect (es-potencia-de-dos? 0) #true)
(check-expect (es-potencia-de-dos? 1) #true)
(check-expect (es-potencia-de-dos? 5) #false)
(check-expect (es-potencia-de-dos? 6) #false)
(check-expect (es-potencia-de-dos? 256) #true)

(define (es-potencia-de-dos? n)
  (if (zero? n) #true (integer? (/ (log n) (log 2)) ))
  )

;=============================================
; Ejercicio 8. Diseñe una función ubicar-mensaje que recibe un mensaje y una lista de números desde el 0 hasta el tamaño de bloque y devuelve el bloque relleno con el mensaje. Además settea las posiciones correspondientes a los bits de corrección (potencias de dos o cero) en el bloque a 0.
;=============================================

; ubicar-mensaje: Listof(Natural) Listof(Natural) -> Listof(Natural)
; Recibe un mensaje y una lista de números desde el 0 hasta el tamaño de bloque y devuelve el bloque relleno con el mensaje. Además settea  las posiciones correspondientes a los bits de corrección (potencias de dos o cero) en el bloque a 0.

(check-expect (ubicar-mensaje (list 1 0 0 1)
                              (range 0 8 1))
              (list 0 0 0 1 0 0 0 1))
(check-expect (ubicar-mensaje (list 1 1 1 1)
                              (range 0 8 1))
              (list 0 0 0 1 0 1 1 1))
(check-expect (ubicar-mensaje (list 1 0 1 0 0 1 0 1 0 0 1)
                              (range 0 16 1))
              (list 0 0 0 1 0 0 1 0 0 0 1 0 1 0 0 1))

(define (ubicar-mensaje mens l)
  (cond [(empty? mens) empty] ; No es necesario analizar si l es vacío, pues l tiene el tamaño exacto del bloque a construir
        [(es-potencia-de-dos? (first l)) (cons 0 (ubicar-mensaje mens (rest l)))]
        [else (cons (first mens) (ubicar-mensaje (rest mens) (rest l)))]
        )
  )

;=============================================
; Ejercicio 9. Diseñe una función calcular-paridades que recibe una lista de listas de posiciones ’grupos’ y un bloque que contiene un mensaje y devuelve una lista de paridades asociadas a cada grupo y calculadas sobre el bloque.
;=============================================

; calcular-paridades:  Listof(Listof(Natural)) Listof(Natural) -> Listof(Natural)
; Recibe una lista de listas de posiciones ’grupos’ y un bloque que contiene un mensaje y devuelve una lista de paridades asociadas a cada grupo y calculadas sobre el bloque.

(check-expect (calcular-paridades (obtener-grupos 16)
                                  (list 0 0 0 0
                                        0 0 0 0
                                        0 0 0 0
                                        0 0 0 0))
              (list 0 0 0 0))

(check-expect (calcular-paridades (obtener-grupos 16)
                                  (list 0 0 0 0
                                        0 1 0 0
                                        0 0 1 0
                                        0 0 0 0))
              (list 1 1 1 1))

(check-expect (calcular-paridades (obtener-grupos 16)
                                  (list 0 0 0 1
                                        0 1 1 1
                                        0 1 1 1
                                        1 1 1 1))
              (list 1 1 1 1))

(check-expect (calcular-paridades (obtener-grupos 16)
                                  (list 0 0 0 0
                                        0 0 1 1
                                        0 0 0 0
                                        1 1 1 0))
              (list 0 1 1 1))

(check-expect (calcular-paridades (obtener-grupos 16)
                                  (list 0 0 0 1
                                        0 0 1 0
                                        0 0 1 0
                                        1 0 0 1))
              (list 0 0 1 1))

(define (calcular-paridades grupos pos)
  (cond [(empty? grupos) empty]
        [else (cons
               (paridad (valores-en-posiciones pos (first grupos)))
               (calcular-paridades (rest grupos) pos))]
        )
  )

;=============================================
; Ejercicio 10. Diseñe una función emparejar que recibe un par de listas y devuelve una lista de pares donde las primeras componentes son elementos de la primera lista y las segundas componentes son elementos de la segunda. La lista resultante tiene el largo de la lista más corta.
;=============================================

; emparejar : Listof(Any) Listof(Any) -> Listof(Par)
; Recibe un par de listas y devuelve una lista de pares donde las primeras componentes son elementos de la primera lista y las segundas componentes son elementos de la segunda. La lista resultante tiene el largo de la lista más corta.

(check-expect (emparejar (list 0 0 0 1
                               0 0 1 0
                               0 0 1 0
                               1 0 0 1)
                         (range 0 16 1))
              (list
               (make-Par 0 0)
               (make-Par 0 1)
               (make-Par 0 2)
               (make-Par 1 3)
               (make-Par 0 4)
               (make-Par 0 5)
               (make-Par 1 6)
               (make-Par 0 7)
               (make-Par 0 8)
               (make-Par 0 9)
               (make-Par 1 10)
               (make-Par 0 11)
               (make-Par 1 12)
               (make-Par 0 13)
               (make-Par 0 14)
               (make-Par 1 15))
              )

(define (emparejar l1 l2)
  (cond [(or (empty? l1) (empty? l2)) empty]
        [else (cons (make-Par (first l1) (first l2)) (emparejar (rest l1) (rest l2)))]
        )
  )


;=============================================
; Ejercicio 11. Diseñe una función ubicar-paridades que recibe una lista de paridades (incluida la paridad del bloque completo para la posición 0) y un bloque con mensaje y devuelve un bloque con las paridades agregadas en las posiciones potencias de 2 y cero.
;=============================================

; recursion-ubicar-paridades: Listof(Natural) Listof(Par) -> Listof(Natural)
; Función auxiliar de ubicar-paridades. Recibe una lista de paridades y una lista emparejada mediante la función emparejar, correspondiente a un bloque con mensaje, y devuelve un bloque con las paridades agregadas en las posiciones potencias de 2 y cero

(define (recursion-ubicar-paridades paridades pares)
  (cond [(empty? pares) empty]
        [(empty? paridades) (cons (Par-p (first pares)) (recursion-ubicar-paridades paridades (rest pares)))]
        [(es-potencia-de-dos? (Par-s (first pares)))
         (cons (first paridades) (recursion-ubicar-paridades (rest paridades) (rest pares)))
         ]
        [else (cons (Par-p (first pares)) (recursion-ubicar-paridades paridades (rest pares)))]
        )
  )

; ubicar-paridades: Listof(Natural) Listof(Natural) -> Listof(Natural)
; Recibe una lista de paridades (incluida la paridad del bloque completo para la posición 0) y un bloque con mensaje y devuelve un bloque con las paridades agregadas en las posiciones potencias de 2 y cero.

(check-expect (ubicar-paridades (list 0 1 1 1 1)
                                (list 0 0 0 0
                                      0 1 0 0
                                      0 0 1 0
                                      0 0 0 0))
              (list 0 1 1 0
                    1 1 0 0
                    1 0 1 0
                    0 0 0 0))

(check-expect (ubicar-paridades (list 0 1 1 1 0)
                                (list 0 0 0 1
                                      0 0 1 0
                                      0 0 1 0
                                      1 0 0 1))
              (list 0 1 1 1
                    1 0 1 0
                    0 0 1 0
                    1 0 0 1))

(check-expect (ubicar-paridades (list 1 1 1 1 1)
                                (list 0 0 0 1
                                      0 1 1 1
                                      0 1 1 1
                                      1 1 1 1))
              (list 1 1 1 1
                    1 1 1 1
                    1 1 1 1
                    1 1 1 1)
              )

(define (ubicar-paridades paridades mens)
  (recursion-ubicar-paridades paridades (emparejar mens (posiciones (length mens))))
  )

;=============================================
; Ejercicio 12. Diseñe una función mensaje-a-bloque que recibe un mensaje y devuelve un bloque con mensaje y códigos de corrección de Hamming.
;=============================================

; mensaje-a-bloque: Listof(Natural) -> Listof(Natural)
; Recibe un mensaje y devuelve un bloque con mensaje y códigos de corrección de Hamming.

(check-expect (mensaje-a-bloque (list 0
                                      0 1 0
                                      1 0 1
                                      0 0 1 0))
              (list 0 0 1 0
                    0 0 1 0
                    1 1 0 1
                    0 0 1 0))

(check-expect (mensaje-a-bloque (list 0
                                      0 0 0
                                      0 1 0
                                      0 0 0 0))
              (list 1 0 1 0
                    0 0 0 0
                    1 0 1 0
                    0 0 0 0))

(check-expect (mensaje-a-bloque (list 0
                                      0 1 1
                                      0 0 0
                                      1 1 1 0))
              (list 0 0 1 0
                    1 0 1 1
                    1 0 0 0
                    1 1 1 0))

(define (mensaje-a-bloque l)
  (local (
          (define MENS-UBIC (ubicar-mensaje l (posiciones (tamaño-bloque (length l)))))
          (define PAR-UBIC (ubicar-paridades (cons 0 (calcular-paridades (obtener-grupos (length MENS-UBIC)) MENS-UBIC)) MENS-UBIC)) ; agregamos el cero de la 1er posición a las paridades para poder calcular luego su paridad
          )
    (cons (paridad PAR-UBIC) (rest PAR-UBIC)) ; calculamos la paridad del bit 0, y reemplazamos el resultado en el bloque con mensaje (posición 0)
    )
  )

;=============================================
; 4.2 Análisis del bloque

#| (Notas propias sobre el enunciado. Solo para entender mejor el desarrollo planteado en el mismo)

Para determinar si hay un error en un bit dado, si consideramos las posiciones que continen un 1, los bits de paridad en dichas posiciones deben estar mal (pues registran la posición del bit con error), mientras que los que estan en posiciones correspondientes a ceros en el bit dado, deben estar bien. Por lo tanto, si analizamos esto, poniendo #t (valor 1) cuando el bit de paridad está mal, y #f (valor 0) cuando el bit de paridad está bien, debemos recuperar la representación en binario del bit con error. Esto para el caso de un único bit con error.
Por ejemplo, si el bit 10 (en binario 1010) es el único mal en un mensaje, los bits de paridad 2 y 4 deben estar mal, mientras que los bits 1 y 3 deben estar bien (debemos leer el número binario de derecha a izquierda si queremos ir desde el bit de paridad 1 al 4).

Vamos a hacerlo por otro camino. Notemos que, si un mensaje no tiene errores, entonces cada bit de paridad cuenta bien la cantidad de 1s que hay (sin contarse a si mismo). Si esa cantidad es par, el bit de paridad es 0, mientras que si es impar, es 1. Luego, como el bit de paridad n registra las posiciones donde la representación en binario tiene un 1 en la posición n, tenemos lo siguiente:
   - si el bit de paridad es 0, la suma de los unos en la posición correspondiente de los bits asociados debe ser par (igual a 0 módulo 2),
   - si el bit de paridad es 1, la suma de los unos en la posición correspondiente de los bits asociados debe ser impar (igual a 1 módulo 2).

Luego, teniendo en cuenta que "sumar binarios" es equivalente a hacer xorL de los mismos, resulta que:
   - si sumamos los binarios que tienen 0 en el bloque, el resultado debe ser el número binario 0,
   - si sumamos los binarios que tienen 1 en el bloque, el resultado debe ser el número binario 0.

Entonces, la suma de todos también debe ser 0, y por lo tanto, basta con analizar uno de los dos, por ejemplo los que tienen 1 en el bloque.

Al hacer esto, si hay un único bit con error, deberíamos sumarlo en el grupo contrario, dando como resultado ese mismo binario (porque se lo sumamos al resto, que da el binario 0).

Por lo tanto, vamos a programar el xorL.
|#

;=============================================
; Ejercicio 13. Diseñe una función xorL que recibe un par de listas y devuelve el resultado de aplicar xor bit a bit.
;=============================================

; xorL: Listof(Natural) Listof(Natural) -> Listof(Natural)
; Recibe un par de listas de 0s y 1s y devuelve el resultado de aplicar xor bit a bit

(check-expect (xorL (list 0 1 0 1)
                    (list 0 0 0 0))
              (list 0 1 0 1))
(check-expect (xorL (list 0 0 1 1)
                    (list 0 0 1 1))
              (list 0 0 0 0))
(check-expect (xorL (list 0 0 1 1)
                    (list 0 1 0 1))
              (list 0 1 1 0))
(check-expect (xorL (list 0 0 1 1)
                    (list 0 1 0 1 1))
              (list 0 1 1 0 1))
(check-expect (xorL (list 0 0 1 1 0)
                    (list 0 1 0 1))
              (list 0 1 1 0 0))

(define (xorL l1 l2)
  (cond [(and (empty? l1) (empty? l2)) empty]
        [(empty? l1) (cons (modulo (first l2) 2) (xorL empty (rest l2)))] ; "agregamos" un 0 a l1, que sumado al elemento de l2, da este último elemento como resultado, al que le aplicamos módulo 2
        [(empty? l2) (cons (modulo (first l1) 2) (xorL (rest l1) empty))] ; idem a caso anterior, con l2
        [else (cons (modulo (+ (first l1) (first l2)) 2) (xorL (rest l1) (rest l2)))]
        )
  )

;=============================================
; Ejercicio 14. Diseñe una función detectar-error que recibe un bloque de bits, realiza el xor de las posiciones en binario que contienen 1 y devuelve la posición en donde se detectó un error como número natural.
;=============================================

; es-uno?: Par -> Boolean
; Función auxiliar. Dada una estructura Par, donde la primer componente es 0 o 1, devuelve #t si es 1, y #f si es 0

(check-expect (es-uno? (make-Par 0 4)) #f)
(check-expect (es-uno? (make-Par 1 5)) #t)
(check-expect (es-uno? (make-Par 0 "a")) #f)
(check-expect (es-uno? (make-Par 1 "b")) #t)
 
(define (es-uno? par)
  (= (Par-p par) 1)
  )


; detectar-error: Listof(Natural) -> Natural
; Recibe un bloque de bits, realiza el xor de las posiciones en binario que contienen 1 y devuelve la posición en donde se detectó un error como número natural.

(check-expect (detectar-error (list 0 1 1 1
                                    1 0 1 0
                                    0 0 1 0
                                    1 0 0 1)) 11)

(check-expect (detectar-error (list 0 0 1 0
                                    1 0 0 1
                                    1 0 0 0
                                    1 1 1 0)) 6)

(check-expect (detectar-error (list 0 0 1 0
                                    1 0 1 1
                                    1 0 0 0
                                    1 0 1 0)) 13)

; Primero emparejamos, luego filtramos los pares que tienen un bit 1, y de esos pares nos quedamos solo con las posiciones. Luego tranformamos a binario y completamos como propone el enunciado
(define (detectar-error l)
  (binario->natural (foldr xorL empty (map natural->binario (map Par-s (filter es-uno? (emparejar l (posiciones (length l))))))))
  )

;=============================================
; Ejercicio 15. Diseñe un predicado bit-0-correcto? que recibe un bloque de bits y devuelve #true en el caso que el bit en posición 0 indique la paridad correcta del bloque.
;=============================================

; bit-0-correcto?: Listof(Natural) -> Boolean
; Recibe un bloque de bits y devuelve #true en el caso que el bit en posición 0 indique la paridad correcta del bloque.

; Si el bit en posición 0 es 0, la suma de los restantes debe ser par, por lo que al sumarle el 0 del bit en posición 0, sigue siendo par.
; Si por el contrario, el bit en posición 0 es 1, la suma de los restantes debe ser impar, por lo que al sumarle el 1 del bit en posición 0, pasara a ser par.
; Por lo tanto basta con comprobar si la suma de todos los bits (incluyendo el que está en posición 0) es par.

(check-expect (bit-0-correcto? (list 0
                                     0 1 1 0))
              #true)
(check-expect (bit-0-correcto? (list 1
                                     0 1 1 0))
              #false)
(check-expect (bit-0-correcto? (list 0
                                     0 1 1 1))
              #false)
(check-expect (bit-0-correcto? (list 1
                                     0 1 1 1))
              #true)

(define (bit-0-correcto? l)
  (= (modulo (foldr + 0 l) 2) 0)
  )

;=============================================
; Ejercicio 16. Diseñe una función mensaje-error que recibe un bloque de bits y devuelve un string que indica si hubo errores. En caso de que el bloque tenga exactamente un error, la función indica la posición.
;=============================================

; mensaje-error: Listof(Natural) -> String
; Recibe un bloque de bits y devuelve un string que indica si hubo errores. En caso de que el bloque tenga exactamente un error, la función indica la posición. Para determinar la cantidad de errores, usamos el siguiente análisis que separa el bit de paridad en cero:
;  - No hay errores en los bits de paridad que no están en la posición 0, y el bit de paridad en 0 es correcto -> No hubo errores
;  - Hay errores en los bits de paridad que no están en la posición 0, y el bit de paridad en 0 es incorrecto -> Hubo exáctamente un error en la posición indicada por la función
;  - Hay errores en los bits de paridad que no están en la posición 0, y el bit de paridad en 0 es correcto -> Hubo más de un error, pero no podemos identificarlos

(check-expect (mensaje-error (list 0 0 1 0
                                   1 0 1 1
                                   1 0 0 0
                                   1 1 1 0))
              "No hay errores")
(check-expect (mensaje-error (list 0 1 1 0
                                   1 0 1 1
                                   1 0 0 0
                                   1 1 1 0))
               "Hay exactamente un error en 1")
(check-expect (mensaje-error (list 0 0 0 0
                                   1 0 1 1
                                   1 0 0 0
                                   1 1 1 0))
              "Hay exactamente un error en 2")
(check-expect (mensaje-error (list 0 0 1 0
                                   1 0 1 0
                                   1 0 0 0
                                   1 1 1 0))
               "Hay exactamente un error en 7")
(check-expect (mensaje-error (list 0 0 1 0
                                   1 0 1 1
                                   1 0 0 0
                                   0 1 1 0))
               "Hay exactamente un error en 12")
(check-expect (mensaje-error (list 0 0 1 1
                                   1 1 1 1
                                   1 0 0 0
                                   1 1 1 0))
               "Hay más de un error")
(check-expect (mensaje-error (list 0 1 1 0
                                   1 0 1 1
                                   1 0 0 0
                                   1 0 1 0))
               "Hay más de un error")

(define (mensaje-error l)
  (local (
    (define POS (detectar-error l)) ; Definimos la posición que devuelve la función detectar-error
        )
    (cond [(and (> POS 0) (bit-0-correcto? l)) "Hay más de un error"]
          [(> POS 0) (string-append "Hay exactamente un error en " (number->string POS))]
          [else "No hay errores"]
          )
    )
  )

;=============================================
; Ejercicio 17. (opcional) Piense cómo agregaría esta funcionalidad de segmentar un mensaje, luego proteger cada segmento con códigos de Hamming y finalmente reconstruir el mensaje en el receptor. Agréguelo en comentarios si desea.
;=============================================

#|
Debemos implementar una función que segmente el mensaje en submensajes de un tamaño dado (salvo el último mensaje que podrá ser más pequeño). Devolveremos una lista con todos los segmentos ordenados, esto es, una lista de listas.
Luego, debemos ejecutar las funciones para proteger cada segmento con códigos de Hamming en la lista de listas (lo haremos mediante recursión).
Finalmente, debemos implementar una función que reconstruya el mensaje. Para ello, debemos reconstruir cada segmento, y concatenar los mensajes obtenidos.

Definiremos varias funciones auxiliares/intermedias.
|#

;---------------------------------------------
; Constante para pruebas
(define LISTA (list 1 2 3 4 5 6 7 8 9 10))


;---------------------------------------------
#|
Comenzamos definiendo las funciones para segmentar el mensaje
|#

; primeros-n: Listof(Any) Natural -> Listof(Any)
; Dada una lista l y un número natural n, devuelve la lista con los primeros n elemenots de l. Si n es mayor que la cantidad de elementos en l, devuelve la lista completa.

(check-expect (primeros-n LISTA 0) empty)
(check-expect (primeros-n LISTA 3) (list 1 2 3))
(check-expect (primeros-n LISTA 7) (list 1 2 3 4 5 6 7))
(check-expect (primeros-n LISTA 10) LISTA)
(check-expect (primeros-n LISTA 11) LISTA)

(define (primeros-n l n)
  (cond [(zero? n) empty]
        [(empty? l) empty]
        [else (cons (first l) (primeros-n (rest l) (sub1 n)))]
        )
  )

; ultimos-n: Listof(Any) Natural -> Listof(Any)
; Dada una lista l y un número natural n, devuelve la lista l sin sus primeros n elemenots. Si n es mayor que la cantidad de elementos en l, devuelve la lista vacía.

(check-expect (ultimos-n LISTA 0) LISTA)
(check-expect (ultimos-n LISTA 3) (list 4 5 6 7 8 9 10))
(check-expect (ultimos-n LISTA 7) (list 8 9 10))
(check-expect (ultimos-n LISTA 10) empty)
(check-expect (ultimos-n LISTA 11) empty)

(define (ultimos-n l n)
  (cond [(zero? n) l]
        [(empty? l) empty]
        [else (ultimos-n (rest l) (sub1 n))]
        )
  )

; segmentar-mensaje: Listof(Natural) Natural -> Listof(Listof(Natural))
; Dado un mensaje y un número natural n, particiona el mensaje en segmentos de tamaño n (salvo quizás el último segmento), devolviendo una lista con los segmentos generados. Si n es cero, devuelve el conjunto vacío.

(check-expect (segmentar-mensaje LISTA 0) empty)
(check-expect (segmentar-mensaje LISTA 1) (list (list 1) (list 2) (list 3) (list 4) (list 5) (list 6) (list 7) (list 8) (list 9) (list 10)))
(check-expect (segmentar-mensaje LISTA 3) (list (list 1 2 3) (list 4 5 6) (list 7 8 9) (list 10)))
(check-expect (segmentar-mensaje LISTA 10) (list LISTA))

(define (segmentar-mensaje l n)
  (cond [(zero? n) empty]
        [(empty? l) empty]
        [else (append (list (primeros-n l n)) (segmentar-mensaje (ultimos-n l n) n))]
    )
  )


;---------------------------------------------
#|
Implementamos la versión de mensaje-a-bloque para un mensaje segmentado.
|#

; mensaje-a-bloque-segmentado: Listof(Natural) Natural -> Listof(Listof(Natural)) 
; Recibe un mensaje y un natural n, segmenta el mensaje en segmentos de tamaño n (salvo a lo sumo el último segmento) y devuelve una lista de bloques con mensaje y códigos de corrección de Hamming de todos los segmentos.

(check-expect (mensaje-a-bloque-segmentado MENSAJE1 4) (list (list 1 1 0 0 0 0 1 1) (list 0 1 1 0 1 0 0 1) (list 0 0 1 1 1 1 0)))
(check-expect (mensaje-a-bloque-segmentado MENSAJE2 3) (list (list 0 1 0 1 1 0 1) (list 1 0 1 0 1 0 1) (list 1 1 0 0 1 1 0) (list 1 1 0 0 1 1)))
(check-expect (mensaje-a-bloque-segmentado MENSAJE3 5) (list (list 0 1 0 1 1 0 1 0 0 0) (list 0 1 0 1 1 0 1 0 0 0) (list 0 0 0 0)))

(define (mensaje-a-bloque-segmentado l n)
  (map mensaje-a-bloque (segmentar-mensaje l n))
  )


;---------------------------------------------
#|
Debemos implementar la corrección de mensajes, y la recuperación de un mensaje a partir de un mensaje con códigos de Hamming incluidos.
|#

; corregir-mensaje: Listof(Natural) Natural -> Listof(Natural)
; Recibe un mensaje l y una posición p, y devuelve el mensaje l cambiando la componente en la posición p

(check-expect (corregir-mensaje (list 1 0 0 1 0) 0) (list 0 0 0 1 0))
(check-expect (corregir-mensaje (list 1 0 0 1 0) 1) (list 1 1 0 1 0))
(check-expect (corregir-mensaje (list 1 0 0 1 0) 2) (list 1 0 1 1 0))
(check-expect (corregir-mensaje (list 1 0 0 1 0) 3) (list 1 0 0 0 0))
(check-expect (corregir-mensaje (list 1 0 0 1 0) 4) (list 1 0 0 1 1))

(define (corregir-mensaje l pos)
  (cond [(zero? pos) (cons (modulo (+ (first l) 1) 2) (rest l))]
        [else (cons (first l) (corregir-mensaje (rest l) (sub1 pos)))])
  )

; recuperar-mensaje: Listof(Natural) -> Listof(Natural)
; Recibe un mensaje con códigos de Hamming emparejado según sus posiciones, y devuelve el mensaje original (elimina las posiciones correspondientes a potencias de 2).

(check-expect (recuperar-mensaje (emparejar (list 1 1 0 0
                                                  0 0 1 1) (posiciones 8)))
              (list 0 0 1 1))
(check-expect (recuperar-mensaje (emparejar (list 0 1 0 1
                                                  1 0 1 0) (posiciones 8)))
              (list 1 0 1 0))
(check-expect (recuperar-mensaje (emparejar (list 0 0 1 0
                                                  1 0 1 1
                                                  1 0 0 0
                                                  1 1 1 0) (posiciones 16)))
              (list 0 0 1 1 0 0 0 1 1 1 0))
(check-expect (recuperar-mensaje (emparejar (list 0 0 1 0
                                                  0 0 1 0
                                                  1 1 0 1
                                                  0 0 1 0) (posiciones 16)))
              (list 0 0 1 0 1 0 1 0 0 1 0))

(define (recuperar-mensaje l)
  (cond [(empty? l) empty]
        [(es-potencia-de-dos? (Par-s (first l))) (recuperar-mensaje (rest l))]
        [else (cons (Par-p (first l)) (recuperar-mensaje (rest l)))]
        )
  )


;---------------------------------------------
#|
Finalmente implementamos la reconstrucción del mensaje. Debemos detectar errores en cada segmento, y si ningún segmento tiene más de un error, podemos corregir todos los errores que encontremos, y devolver el mensaje original.

Vamos a implementar primero una función que detecte si al menos un segmento tiene más de un error. Luego, si estamos en dicho caso, la función reconstruir-mensaje devolverá un mensaje acorde, y en caso contrario corregirá los errores en cada segmento (si hay alguno), recuperará de cada segmento con códigos de Hamming el correspondiente segmento en el mensaje original, y los unirá para devolver el mensaje completo.
|#

; muchos-errores?: Listof(Listof(Natural)) -> Boolean
; Recibe una lista de segmentos de mensaje, y determina si alguno contiene más de un error

(check-expect (muchos-errores? (list (list 1 1 0 0 0 0 1 1) (list 0 1 1 0 1 0 0 1) (list 0 0 1 1 1 1 0))) #f)
(check-expect (muchos-errores? (list (list 1 0 0 0 0 0 1 1) (list 0 1 1 0 1 1 0 1) (list 0 0 1 1 0 1 0))) #f)
(check-expect (muchos-errores? (list (list 1 1 0 0 0 0 1 1) (list 0 1 1 0 1 1 1 1) (list 0 0 1 1 1 1 0))) #t)

(define (muchos-errores? l)
  (cond [(empty? l)  #f] ; Caso base (ningún segmento tuvo más de un error)
        [(string=? (substring (mensaje-error (first l)) 0 7) "Hay más") #t] ; Por como está programada la función mensaje-error, con esto basta para saber si el segmento tiene más de un error
        [else (muchos-errores? (rest l))]
        )
  )

; reconstruir-mensaje: Listof(Listof(Natural)) -> Listof(Natural)
; Recibe una lista con segmentos de mensaje con códigos de Hamming, y en caso de que ninguno tenga más de un error, los corrige y devuelve el mensaje reconstruido. En caso contrario devuelve el mensaje "No es posible reconstruir el mensaje".

(check-expect (reconstruir-mensaje (list (list 1 1 0 0
                                               0 0 1 1)
                                         (list 0 1 1 0
                                               1 0 0 1)
                                         (list 0 0 1 1
                                               1 1 0)))
              (list 0 0 1 1 0 0 0 1 1 1 0))
(check-expect (reconstruir-mensaje (list (list 1 0 0 0
                                               0 0 1 1)
                                         (list 0 1 1 0
                                               1 1 0 1)
                                         (list 0 0 1 1
                                               0 1 0)))
              (list 0 0 1 1 0 0 0 1 1 1 0))
(check-expect (reconstruir-mensaje (list (list 1 1 0 0
                                               0 0 1 1)
                                         (list 0 1 1 0
                                               1 1 1 1)
                                         (list 0 0 1 1
                                               1 1 0)))
              "No es posible reconstruir el mensaje")

#|
Separamos nuevamente la recursión de la función principal, para poder detectar primero si hay algún segmento con más de un error (con la función muchos-errores?) y en dicho caso devolver el mensaje correspondiente (sin entrar en la recursión).
|#

(define (reconstruir-mensaje-recursion l)
  (cond [(empty? l) empty]
        [(string=? (mensaje-error (first l)) "No hay errores")
         (append (recuperar-mensaje (emparejar (first l) (posiciones (length (first l))))) (reconstruir-mensaje (rest l)))]
        ; Cómo ya descartamos que algún segmento tenga más de un error, nos queda solo el caso en que el segmento tenga un error (que se debe corregir)
        [else (append (recuperar-mensaje (emparejar (corregir-mensaje (first l) (detectar-error (first l))) (posiciones (length (first l))))) (reconstruir-mensaje-recursion (rest l)))]
        )
  )

(define (reconstruir-mensaje l)
  (if (muchos-errores? l)
      "No es posible reconstruir el mensaje"
      (reconstruir-mensaje-recursion l))
  )
