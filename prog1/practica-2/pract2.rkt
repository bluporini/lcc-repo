;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-intermediate-reader.ss" "lang")((modname Pract2) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
; ------------------------------------- ;
; Programación 1 - Práctica 2           ;
; --------------------------------------;

; Diseñemos funciones simples
; ===========================

; ===========================================================================================
; Ejercicio 1. Diseñe una función distancia-origen, que recibe dos números x e y, devolviendo
; como resultado la distancia al origen del punto (x,y).
; ===========================================================================================

; distancia-origen : Number Number -> Number

; entrada: 1 0, salida: 1
; entrada: 0 2, salida: 2
; entrada: 4 3, salida: 5


(define (distancia-origen x y)
  (sqrt (+ (sqr x) (sqr y)))
  )

; ===========================================================================================
; Ejercicio 2. Diseñe una función distancia-puntos, que recibe cuatro números x1, y1, x2 e y2
; y devuelve la distancia entre los puntos (x1, y1) y (x2, y2).
; ===========================================================================================

; distancia-puntos : Number Number Number Number -> Number

; entrada: 1 0 0 0, salida: 1
; entrada: 0 2 0 1, salida: 1
; entrada: 5 4 1 1, salida: 5


(define (distancia-puntos x y z w)
  (sqrt (+ (sqr (- x z)) (sqr (- y w))))
  )

; ===========================================================================================
; Ejercicio 3. Diseñe la función vol-cubo que recibe la longitud de la arista de un cubo y
; calcula su volumen.
; ===========================================================================================

; vol-cubo : Number -> Number

; entrada: 1, salida: 1
; entrada: 2, salida: 8
; entrada: 5, salida: 125


(define (vol-cubo x)
  (* x x x)
  )

; ===========================================================================================
; Ejercicio 4. Diseñe la función area-cubo que recibe la longitud de la arista de un cubo y
; calcula su área.
; ===========================================================================================

; area-cubo : Number -> Number

; entrada: 1, salida: 6
; entrada: 2, salida: 24
; entrada: 5, salida: 150


(define (area-cubo x)
  (* x x 6)
  )

; ===========================================================================================
; Ejercicio 5. Diseñe la función string-insert, que consume un string y un número i e inserta
; "-" en la posición i-ésima del string.
; ===========================================================================================

; string-insert : Number -> Number

; entrada: "abcd" 2, salida: "a-bcd"
; entrada: "abcd" 1, salida: "-abcd"


(define (string-insert s i)
  (string-append (substring s 0 i)
                 "-"
                 (substring s i)
                 )
  )


; ===========================================================================================
; Ejercicio 6. Diseñe la función string-last, que extrae el último caracter de una cadena no
; vacía.
; ===========================================================================================

; string-last : String -> String

; entrada: "abcd", salida: "d"
; entrada: "abcd1", salida: "1"

(define (string-last s)
  (substring s (- (string-length s) 1)))

; ===========================================================================================
; Ejercicio 7. Diseñe la función string-remove-last, que recibe una cadena y devuelve la misma
; cadena sin el último caracter.
; ===========================================================================================

; string-remove-last : String -> String

; entrada: "abcd", salida: "abc"
; entrada: "abcd1", salida: abcd"

(define (string-remove-last s)
  (substring s 0 (- (string-length s) 1)))

; Testeando funciones
; ===================

; ===========================================================================================
; Ejercicio 8. Para cada una de las funciones diseñadas en la sección anterior, agregue las
; líneas de código necesarias para automatizar los casos de prueba.
; ===========================================================================================

(check-expect (distancia-origen 1 0) 1)
(check-expect (distancia-origen 0 2) 2)
(check-expect (distancia-origen 4 3) 5)

(check-expect (distancia-puntos 1 0 0 0) 1)
(check-expect (distancia-puntos 0 2 0 1) 1)
(check-expect (distancia-puntos 5 4 1 1) 5)

(check-expect (vol-cubo 1) 1)
(check-expect (vol-cubo 2) 8)
(check-expect (vol-cubo 5) 125)

(check-expect (area-cubo 1) 6)
(check-expect (area-cubo 2) 24)
(check-expect (area-cubo 5) 150)

(check-expect (string-insert "hola" 0) "-hola")
(check-expect (string-insert "hola" 2) "ho-la")
(check-expect (string-insert "hola" 4) "hola-")

(check-expect (string-last "hola") "a")
(check-expect (string-last "abc") "c")
(check-expect (string-last "x") "x")

(check-expect (string-remove-last "hola") "hol")
(check-expect (string-remove-last "abc") "ab")
(check-expect (string-remove-last "x") "")

; Más ejercicios
; ==============

; ===========================================================================================
; Ejercicio 9. Un Instituto de Portugués decide lanzar las siguientes promociones buscando
; aumentar la cantidad de alumnos:

; - Si se anotan 2 amigos, cada uno obtiene un 10% de descuento sobre el valor de la cuota; mientras
; que si se anotan 3 o más el descuento alcanza el 20%

; - Si al momento de pagar se decide abonar 2 meses juntos se recibe un descuento del 15%; en caso de
; cancelar 3 o más meses a la vez la reducción es del 25%

; Las promociones son combinables, pero nunca pueden superar el 35% de descuento. El valor original
; de la cuota mensual es de $650.

; La administración del Instituto nos solicitó diseñar la función monto-persona, la cual recibe la
; cantidad de personas que se están anotando y la cantidad de meses que abonan (para que se aplique
; la promoción deben pagar la misma cantidad de meses), y devuelve el monto que el Instituto debe
; cobrarle a cada uno. Para desarrollar monto-persona es conveniente definir ciertas constantes,
; ya que los precios pueden variar con el tiempo.

; Ejemplos:

; - Supogamos que Pedro y Juan deciden anotarse al curso de Portugués pagando 2 meses juntos, obtendrán
; un descuento del 25%, debiendo pagar $975 cada uno.

; - Si Pedro y Juan también invitan a Paula y cancelan 3 meses juntos, recibirán una reducción del 35%,d
; debiendo abonar $1267.50 cada uno.

; - Si José se anota solo, pero paga 5 cuotas juntas, entonces deberá abonar $2437.5
; ===========================================================================================

; Representamos la cantidad de personas, la cantidad de meses que se abonan y el monto a cobrar como números.
; Representamos el porcentaje de descuento con un número entre 0 y 1.

(define CUOTA 650)
(define MAX-DESCUENTO 0.35)
(define DESCUENTO-2-PERSONAS 0.1)
(define DESCUENTO-3-PERSONAS 0.2)
(define DESCUENTO-2-MESES 0.15)
(define DESCUENTO-3-MESES 0.25)

; Recibe la cantidad de personas que se están anotando y la cantidad de meses que abonan,
; y devuelve el monto en pesos que el instituto debe cobrarle a cada estudiante.

(check-expect (monto-persona 2 2) 975)
(check-expect (monto-persona 3 3) 1267.5)
(check-expect (monto-persona 1 5) 2437.5)

; monto-persona: Number Number -> Number
(define (monto-persona p m)
  (* CUOTA m (- 1 (porcentaje-descuento p m))))

; Toma la cantidad de personas que se están anotando conjuntamente y la cantidad de
; meses que abonan y calcula el porcentaje de descuento que corresponde según las ofertas
; vigentes, considerando la cota máxima de descuento 0.35

(check-expect (porcentaje-descuento 2 2) (+ 0.1 0.15))
(check-expect (porcentaje-descuento 3 3) 0.35)
(check-expect (porcentaje-descuento 1 5) 0.25)
(check-expect (porcentaje-descuento 5 1) 0.2)

; porcentaje-descuento: Number Number -> Number
(define (porcentaje-descuento p m)
  (min MAX-DESCUENTO (+ (porcentaje-descuento-persona p) (porcentaje-descuento-mes m))))

; Toma la cantidad de personas que se están anotando y
; calcula el porcentaje de descuento que corresponde aplicar.

(check-expect (porcentaje-descuento-persona 8) 0.2)
(check-expect (porcentaje-descuento-persona 3) 0.2)
(check-expect (porcentaje-descuento-persona 2) 0.1)
(check-expect (porcentaje-descuento-persona 1) 0)

; porcentaje-descuento-persona: Number -> Number
(define (porcentaje-descuento-persona p)
  (if (>= p 3) DESCUENTO-3-PERSONAS (if (>= p 2) DESCUENTO-2-PERSONAS 0)))


; porcentaje-descuento-mes toma la cantidad de meses que se están cancelando y
; calcula el porcentaje de descuento que corresponde aplicar.

(check-expect (porcentaje-descuento-mes 8) 0.25)
(check-expect (porcentaje-descuento-mes 3) 0.25)
(check-expect (porcentaje-descuento-mes 2) 0.15)
(check-expect (porcentaje-descuento-mes 1) 0)

; porcentaje-descuento-mes: Number -> Number
(define (porcentaje-descuento-mes m)
  (cond [(>= m 3) DESCUENTO-3-MESES]
        [(>= m 2) DESCUENTO-2-MESES]
        [else 0]))

; ===========================================================================================
; Ejercicio 10. Tomando como base los resultados obtenidos en un laboratorio de análisis clínicos,
; un médico determina si una persona tiene anemia o no, lo cual depende de su nivel de hemoglobina
; en la sangre y de su edad.

; Si el nivel de hemoglobina que tiene una persona es menor que el valor mínimo que le corresponde
; de acuerdo a su edad, el resultado del análisis es "anemia positivo" y en caso contrario es
; "anemia negativo".

; El médico se basa en los siguientes valores mínimos para cada grupo de edades:

; <> edad <= 1 mes: nivel mínimo de hemoglobina normal 13 g/dl

; <> 1 mes < edad <= 6 meses: nivel mínimo de hemoglobina normal 10 g/dl

; <> 6 meses < edad <= 12 meses: nivel mínimo de hemoglobina normal 11 g/dl

; <> 1 año < edad <= 5 años: nivel mínimo de hemoglobina normal 11.5 g/dl

; <> 5 años < edad <= 10 años: nivel mínimo de hemoglobina normal 12.6 g/dl

; <> 10 años < edad: nivel mínimo de hemoglobina normal 13 g/dl

; Diseñe una función anemia que recibiendo la edad de una persona expresada en meses y la
; hemoglobina en sangre expresada en g/dl devuelva #true si la persona está anémica, #false
; en caso contrario.
; ===========================================================================================

; anemia : Number Number -> Boolean
; Recibe la edad (en meses) y la hemoglobina (g/dl).
; Devuelve #true si la persona tiene anemia.

(check-expect (anemia 1 12) #true)
(check-expect (anemia 1 13) #false)
(check-expect (anemia 4 9.5) #true)
(check-expect (anemia 4 10) #false)
(check-expect (anemia 24 11) #true)
(check-expect (anemia 24 12) #false)
(check-expect (anemia 150 12.8) #true)
(check-expect (anemia 150 13.2) #false)

(define (anemia edad hb)
  (cond
    [(<= edad 1)  (< hb 13)]
    [(<= edad 6)  (< hb 10)]
    [(<= edad 12) (< hb 11)]
    [(<= edad 60) (< hb 11.5)]
    [(<= edad 120) (< hb 12.6)]
    [else        (< hb 13)]
    )
  )

; ===========================================================================================
; Ejercicio 11. Decimos que una terna de números a,b,c es autopromediable si uno de sus valores
; concide con el promedio de los otros dos.

; Por ejemplo, la terma (7,5,9) es autopromediable puesto que 7 es el promedio entre 5 y 9.

; Diseñe una función que dados tres números, devuelva el producto de ellos en caso que formen
; una terna autopromediable, y la suma de los mismos en caso contrario.

; Defina todas las constantes y funciones auxiliares que crea convenientes para obtener un
; buen diseño.
; ===========================================================================================

; autopromediable? : Number Number Number -> Boolean
; Determina si una terna es autopromediable.

(check-expect (autopromediable? 7 5 9) #true)
(check-expect (autopromediable? 1 2 3) #true)
(check-expect (autopromediable? 2 2 2) #true)
(check-expect (autopromediable? 1 4 6) #false)
(check-expect (autopromediable? 1 4 7) #true)

(define (autopromediable? a b c)
  (or (= a (/ (+ b c) 2))
      (= b (/ (+ a c) 2))
      (= c (/ (+ a b) 2))))


; operar-terna : Number Number Number -> Number
; Devuelve el producto si la terna es autopromediable,
; y la suma en caso contrario.

(check-expect (operar-terna 7 5 9) 315)
(check-expect (operar-terna 1 2 3) 6)
(check-expect (operar-terna 2 2 2) 8)
(check-expect (operar-terna 1 4 6) 11)
(check-expect (operar-terna 1 4 7) 28)

(define (operar-terna a b c)
  (if (autopromediable? a b c)
      (* a b c)
      (+ a b c)))

; ===========================================================================================
; Ejercicio 12. El consumo promedio de una Chevrolet Zafira modelo 2010 es de 8km/l en ciudad
; y 11km/l en ruta. Es decir, ese modelo de auto utiliza un litro de nafta para recorrer 8km
; en ciudad, pero en ruta la misma cantidad de combustible alcanza para recorrer 11km.

; Estos valores fueron calculados utilizando nafta grado 2 (conocida como "súper"). Al cargar
; combustible con nafta grado 3 (conocida como "premium"), el rendimiento mejora un 10%. Por
; lo tanto, con cada litro de combustible grado 3 se puede recorrer un 10% más de distancia
; de la especificada en el párrafo anterior.

; Diseñe una función autonomía, que dados los siguientes argumentos:

; - La cantidad de litros restantes en el tanque de combustible, y
; - La clase de combustible que se está utilizando,

; devuelva un string indicando la autonomía del auto, tanto en ciudad como en ruta.
; Por ejemplo, si quedan 20 litros de nafta grado 2 en el tanque de combustible, se espera
; que el string que devuelva la función autonomía sea

; "Autonomía en ciudad: 160km. Autonomía en ruta: 220km."

; En cambio, si quedan 20 litros de nafta grado 3, se espera que el string sea:

; "Autonomía en ciudad: 176km. Autonomía en ruta: 242km."

; Utilice constantes y todas las funciones auxiliares que crea conveniente para lograr un
; buen diseño.
; ===========================================================================================

; Constantes globales
(define KM-CIUDAD 8)
(define KM-RUTA 11)
(define FACTOR-PREMIUM 1.1)

; rendimiento : Number Number -> Number
; Calcula los km por litro según el tipo de combustible.

(define (rendimiento km-litro combustible)
  (if (= combustible 3)
      (* km-litro FACTOR-PREMIUM)
      km-litro))

; autonomia : Number Number -> String
; Recibe los litros disponibles y el tipo de combustible.

(check-expect (autonomia 20 2) "Autonomía en ciudad: 160km. Autonomía en ruta: 220km.")
(check-expect (autonomia 20 3) "Autonomía en ciudad: 176km. Autonomía en ruta: 242km.")

(define (autonomia litros combustible)
  (string-append
   "Autonomía en ciudad: "
   (number->string
    (* litros (rendimiento KM-CIUDAD combustible)))
   "km. Autonomía en ruta: "
   (number->string
    (* litros (rendimiento KM-RUTA combustible)))
   "km."))