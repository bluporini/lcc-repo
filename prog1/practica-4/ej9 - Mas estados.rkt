;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-intermediate-reader.ss" "lang")((modname |Ej9 - Mas estados|) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
; ---------------------------- ;
; Programación 1 - Práctica 4  ;
; Ejercicio 9                  ;
; Más estados                  ;
; ---------------------------- ;

#|
En este ejercicio se propone diseñar un graficador de figuras geométricas. El graficador consiste de una imagen, inicialmente vacía, sobre la cual se irá agregando una nueva figura geométrica con cada click del mouse. A su vez, el graficador permite cambiar por medio del teclado la forma, el tamaño y el color de la próxima figura geométrica que va a dibujar. Deberá elegir una estructura adecuada para representar a los estados, de modo que le permita cumplir con los siguientes requerimientos.

Al hacer click sobre la imagen, se debe dibujar una figura geométrica donde se realizó el click, repetando la forma, el tamaño y el color indicados. Inicialmente, la forma debe ser un círculo, el color rojo y el radio 20. En caso de haber otras figuras sobre la imagen, ellas no se deben borrar con el click.

La tecla "t" cambia la forma de la próxima figura geométrica a un triángulo, "c" a un cuadrado, "e" a una estrella y "o" a un círculo.

La tecla "+" aumenta el tamaño de la próxima figura geométrica en una unidad y "-" la reduce en una unidad, procurando que el tamaño nunca sea menor a 1.

Elija 6 colores de su preferencia. Las teclas "f1", "f2", ... y "f6" cambian el color de la próxima figura geométrica según los colores elegidos.

La tecla espacio debe borrar todas las figuras geométricas y dejar la imagen vacía.
|#

