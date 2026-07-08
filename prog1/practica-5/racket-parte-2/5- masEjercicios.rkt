;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-intermediate-reader.ss" "lang")((modname |5- Mas ejercicios|) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
; ------------------------------------------------------- ;
; Programación 1 - Práctica 5, parte 2 - Sección 5        ;
; Más ejercicios                                          ;
; ------------------------------------------------------- ;

(require 2htdp/image)

; ==================================================================================================================
; Ejercicio 23. Diseñe una función sumcuad que dada una lista de números, devuelve la suma de sus
; cuadrados. Para la lista vacía, devuelve 0.
; ==================================================================================================================

; Dada una lista l, podemos dividir este problema en dos tareas:

; - Calcular los cuadrados de todos los elementos de l, y
; - sumar estos valores.

; Diseñamos una solución para cada tarea:

; cuadrados : ListN -> ListN
; calcula los cuadrados de todos los elementos de una lista de números

(check-expect (cuadrados (list 1 2 3 4 5)) (list 1 4 9 16 25))
(check-expect (cuadrados empty) empty)
(check-expect (cuadrados (list 11 13 9)) (list 121 169 81))

(define (cuadrados l) (map sqr l))

; suma : ListN -> Number
; suma todos los elementos de una lista de números

(check-expect (suma (list 1 2 3 4 5)) 15)
(check-expect (suma empty) 0)
(check-expect (suma (list 11 13 9)) 33)

(define (suma l) (foldr + 0 l))

; Ahora podemos simplemente combinar ambas partes para resolver el problema:

; sumcuad : ListN -> Number
; suma los cuadrados de una lista de números

(check-expect (sumcuad (list 1 2 3 4 5)) 55)
(check-expect (sumcuad empty) 0)
(check-expect (sumcuad (list 11 13 9)) 371)

(define (sumcuad l) (suma (cuadrados l)))

; ==================================================================================================================
; Ejercicio 24. Diseñe la función sumdist, que dada una lista l de estructuras posn, devuelve la suma de las
; distancias al origen de cada elemento de l.
; ==================================================================================================================

; dist-origen : Posn -> Number
; Calcula la distancia al origen de un Posn

(define (dist-origen p)
  (sqrt (+ (sqr (posn-x p))
           (sqr (posn-y p)))))

; sumdist : Listof(Posn) -> Number

(check-expect (sumdist (list (make-posn 3 4) (make-posn 0 3))) 8)
(check-expect (sumdist (list (make-posn 4 3)
                             (make-posn 0 0)
                             (make-posn 1 0)))
              6
              )

(define (sumdist l)
  (foldr + 0 (map dist-origen l)) 
     
  )

; ==================================================================================================================
; Ejercicio 25. Diseñe una función multPos, que dada una lista de números l, multiplique entre sí los números
; positivos de l.
; ==================================================================================================================

; multPos : Listof(Number) -> Number

(check-expect (multPos (list 3 -2 4 0 1 -5)) 12)

(define (multPos l)
  (foldr * 1 (filter positive? l))
  )

; ==================================================================================================================
; Ejercicio 26. Diseñe una función sumAbs, que dada una lista de números, devuelve la suma de sus valores absolutos.
; ==================================================================================================================

(check-expect (sumAbs (list 3 -2 4 0 1 -5)) 15)

(define (sumAbs l)
  (foldr + 0 (map abs l))
  )

; ==================================================================================================================
; Ejercicio 27. Diseñe la función raices, que dada una lista de números l, devuelve una lista con las raíces
; cuadradas de los números no negativos de l.
; ==================================================================================================================

; nonnegative? : Number -> Boolean
; determina si un número es no negativo o no

(define (nonnegative? n)
  (>= n 0)
  )

; raices : Listof(Number) -> Listof(Number)

(check-expect (raices (list 16 -4 9 0)) (list 4 3 0))

(define (raices l)
  (map sqrt (filter nonnegative? l))
  )

; ==================================================================================================================
; Ejercicio 28. Diseñe la función saa, que dada una lista de imágenes, devuelva la suma de las áreas de aquellas
; imágenes "Anchas".
; ==================================================================================================================

; ancha? : Image -> Boolean
; devuelve #true si la imagen es más ancha que alta

(define (ancha? img)
  (> (image-width img)
     (image-height img)))

; area : Image -> Number
; devuelve el área de la imagen

(define (area img)
  (* (image-width img)
     (image-height img)))

; saa : Listof(Image) -> Number

(check-expect (saa (list (circle 20 "solid" "red")
              (rectangle 40 20 "solid" "blue")
              (rectangle 10 20 "solid" "yellow")
              (rectangle 30 20 "solid" "green")))
              1400)

(define (saa l)
  (foldr + 0 (map area (filter ancha? l)))
  )

; ==================================================================================================================
; Ejercicio 29. Diseñe la función algun-pos, que toma una lista de listas de números y devuelve #true si y sólo si
; para alguna lista la suma de sus elementos es positiva.
; ==================================================================================================================

; sumList : Listof(Number) -> Number
; Calcula la suma de los elementos de una lista

(define (sumList l)
  (foldr + 0 l)
  )

; algun-pos : Listof(listof(Number)) -> Boolean

(check-expect (algun-pos (list (list 1 3 -4 -2) (list 1 2 3 -5) (list 4 -9 -7 8 -3))) #true)
(check-expect(algun-pos (list empty (list 1 2 3))) #true)
(check-expect(algun-pos (list (list -1 2 -3 4 -5) empty (list -3 -4))) #false)

(define (algun-pos l)
  (cons? (filter positive? (map sumList l)))
  )

; ==================================================================================================================
; Ejercicio 30. Diseñe la función long-lists, que toma una lista de listas y devuelve #true si y sólo si las
; longitudes de todas las sublistas son mayores a 4.
; ==================================================================================================================

; long4? : List -> Boolean
; determina si una lista tiene menos 4 elementos

(define (long4? l)
  (not (and (cons? l)
            (cons? (rest l))
            (cons? (rest (rest l)))
            (cons? (rest (rest (rest l)))))
       )
  )

; long-lists : Listof(List) -> Boolean

(check-expect (long-lists (list (list 1 2 3 4 5) (list 1 2 3 4 5 6) (list 87 73 78 83 33))) #true)
(check-expect (long-lists (list '() '() (list 1 2 3))) #false)
(check-expect (long-lists (list (list 1 2 3 4 5) empty)) #false)

(define (long-lists l)
  (empty? (filter long4? l))
  )

; ==================================================================================================================
; Ejercicio 31. Diseñe una función todos-true que toma una lista de valores de cualquier tipo, y devuelve #true si y
; sólo si todos los valores booleanos de la lista son verdaderos. Caso contrario, devuelve #false.
; ==================================================================================================================

; y : Boolean Boolean -> Bollean
; función "and"

(define (y b1 b2)
  (and b1 b2)
  )

; todos-true : List -> Boolean

(check-expect (todos-true (list 5 #true "abc" #true "def")) #true)
(check-expect (todos-true (list 1 #true (circle 10 "solid" "red") -12 #false)) #false)

(define  (todos-true l)
  (foldr y #true (filter boolean? l))
  )

; ==================================================================================================================
; Ejercicio 32. Dada la definición de la estructura alumno:

(define-struct alumno [nombre nota faltas])
; alumno  (String, Number, Natural). Interpretación
; - nombre representa el nombre del alumno.
; - nota representa la calificación obtenida por el alumno (entre 0 y 10).
; - faltas: número de clases a las el alumno no asistió.

; Diseñe las siguientes funciones:

; destacados, que dada una lista de alumnos, devuelve una lista con el nombre de aquellos alumnos que sacaron una
; nota mayor o igual a 9.

; destacados : Listof(alumno) -> Listof(String)

(check-expect (destacados (list (make-alumno "Ada Lovelace" 10 20) (make-alumno "Carlos Software" 3.5 12)))
              (list "Ada Lovelace"))

(define (destacados l)
  (local [(define (mayorIgual9 alum)
            ; mayorIgual9 : alumno -> Boolean
            ; retorna #true si la nota de alumno es mayor o igual a 9.
            (<= 9 (alumno-nota alum))
            )]
    (map alumno-nombre (filter mayorIgual9 l))
    )
  )

; condicion, que dado un alumno, determine su condición de acuerdo a las siguientes reglas:
; - Si la nota es mayor o igual a 8, su condición es "promovido".
; - Si la nota es menor a 6, su condición es "libre".
; - En cualquier otro caso, la condición es "regular".

; condicion : alumno -> String

(check-expect (condicion (make-alumno "Ada Lovelace" 10 20)) "promovido")
(check-expect (condicion (make-alumno "Beto Perez" 4 20)) "libre")
(check-expect (condicion (make-alumno "Beto Perez" 7 20)) "regular")

(define (condicion alum)
  (if (< (alumno-nota alum) 6)
      "libre"
      (if (< (alumno-nota alum) 8)
          "regular"
          "promovido"
          )
      )
  )

; exito, que dada una lista de alumnos, devuelve #true si ninguno está libre. Caso contrario, devuelve #false.

; exito : Listof(alumno) -> Boolean

(check-expect (exito (list (make-alumno "Juan Computación" 5 13)
             (make-alumno "Carlos Software" 3.5 12)
             (make-alumno "Ada Lovelace" 10 20))) #false)

(define (exito l)
  (local [(define (libre? s)
            ; libre? : String -> Boolean
            ; Retorna #true si el String es igual a "libre"
            (string=? s "libre")
            )]
    (empty? (filter libre? (map condicion l)))
    )
  )

; faltas-regulares, que dada una lista de alumnos, devuelve la suma de las ausencias de los alumnos regulares.

; faltas-regulares : Listof(alumno) -> Number

(check-expect (faltas-regulares (list (make-alumno "Juan Computación" 7 2)
                        (make-alumno "Carlos Software" 3.5 4)
                        (make-alumno "Ada Lovelace" 10 1))) 2)

(define (faltas-regulares l)
  (local [(define (regular? alum)
            ; regular? : alumno -> Boolean
            ; Retorna #true si el alumno es "regular"
            (string=? (condicion alum) "regular")
            )]
    (foldr + 0 (map alumno-faltas (filter regular? l)))
    )
  )

; promovidos-ausentes, que dada una lista de alumnos, devuelve una lista con el nombre de aquellos alumnos promovidos que no asistieron a tres o más clases.

; promovidos-ausentes : Listof(alumnos) -> Listof(String)

(check-expect (promovidos-ausentes (list (make-alumno "Juan Computación" 9 3)
                        (make-alumno "Carlos Software" 3.5 2)
                        (make-alumno "Ada Lovelace" 10 1))) (list "Juan Computación"))

(define (promovidos-ausentes l)
  (local [(define (prom3? alum)
            ; prom3? : alumno -> Boolean
            ; Retorna #true si el alumno es "promovido" y no asistió a 3 o más clases
            (and (string=? (condicion alum) "promovido") (>= (alumno-faltas alum) 3))
            )]
    (map alumno-nombre (filter prom3? l))
    )
  )