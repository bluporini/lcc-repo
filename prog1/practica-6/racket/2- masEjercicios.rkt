;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-intermediate-reader.ss" "lang")((modname |2- Mas Ejercicios|) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
; ------------------------------------- ;
; Programación 1 - Práctica 6           ;
; Más Ejercicios                        ;
; --------------------------------------;

; ======================================================================================================
; Ejercicio 15. Diseñe una función list-insert que reciba una lista, un elemento x y un número natural i,
; e inserte a x en la i-ésima posición de la lista. En el caso de que i sea mayor o igual al largo de la
; lista, entonces x se debe agregar al final de la lista.
; ======================================================================================================

; list-insert : Listof(Any) Any Natural -> List

(check-expect (list-insert (list 5 9 10 -2) 8 0) (list 8 5 9 10 -2))
(check-expect (list-insert (list 5 9 10 -2) 8 2) (list 5 9 8 10 -2))
(check-expect (list-insert (list 5 9 10 -2) 8 4) (list 5 9 10 -2 8))
(check-expect (list-insert empty 8 3) (list 8))

(define (list-insert l x i)
  (cond
    [(empty? l) (list x)]
    [(zero? i) (cons x l)]
    [else (cons (first l) (list-insert (rest l) x (sub1 i)))]
    )
  )

; ======================================================================================================
; Ejercicio 16. Diseñe una función tomar que reciba una lista y un número natural n y devuelva la lista
; que resulta de tomar los primeros n elementos de la lista. En el caso de que n sea mayor o igual al
; largo de la lista, entonces se debe devolver la lista original.
; ======================================================================================================

; tomar : Listof(Any) Natural -> Listof(Any)

(check-expect (tomar (list 5 2 1 9) 0) empty)
(check-expect (tomar (list 5 2 1 9) 2) (list 5 2))
(check-expect (tomar (list 5 2 1 9) 4) (list 5 2 1 9))
(check-expect (tomar (list 5 2 1 9) 7) (list 5 2 1 9))

(define (tomar l n)
  (cond [(zero? n) '()]
        [(empty? l) '()]
        [else (cons (first l) (tomar (rest l) (sub1 n)))]
        )
  )

; ======================================================================================================
; Ejercicio 17. Diseñe una función eliminar-n que reciba una lista, un elemento e y un natural n y elimine
; las primeras n ocurrencias del elemento e en la lista. En caso de que n sea mayor o igual al número de
; ocurrencias del elemento, debe eliminar todas las ocurrencias.
; ======================================================================================================

; eliminar-n : Listof(Any) Any Natural -> Listof(Any)

(check-expect (eliminar-n (list 1 2 1 1 1 2 1) 1 3) (list 2 1 2 1))
(check-expect (eliminar-n (list 1 2 2 1 2) 1 3) (list 2 2 2))

(define (eliminar-n l e n)
  (cond [(zero? n) l]
        [(empty? l) '()]
        [(equal? (first l) e) (eliminar-n (rest l) e (sub1 n))]
        [else (cons (first l) (eliminar-n (rest l) e n))]
        )
  )

; ======================================================================================================
; Ejercicio 18. Diseñe una función member-n que reciba una lista, un elemento x y un natural n y
; determine si existen exactamente n ocurrencias de x en la lista.
; ======================================================================================================

; member-n : Listof(Any) Any Natural -> Boolean

(check-expect (member-n (list 1 2 1 1 1 2 1) 1 5) #true)
(check-expect (member-n (list 1 2 2 1 2) 1 3) #false)
(check-expect (member-n (list 2 1 2 1 2 2) 2 3) #false)


(define (member-n l e n)
  (cond [(empty? l) (if (zero? n) #true #false)]
        [(equal? (first l) e) (member-n (rest l) e (sub1 n))]
        [else (member-n (rest l) e n)]
        )
  )