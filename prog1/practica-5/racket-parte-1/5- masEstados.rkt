;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-intermediate-reader.ss" "lang")((modname |Pract5.1.5 - Mas estados|) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #f)))
; ------------------------------------------------------- ;
; Programación 1 - Práctica 5, parte 1 - Sección 5        ;
; Más estados                                             ;
; ------------------------------------------------------- ;

(require 2htdp/image)
(require 2htdp/universe)

#|
Ejercicio 30. En el ejercicio 8 de la Práctica 3 diseñamos un programa que dibuja estrellas sobre un cielo vacío. En particular, habíamos elegido como estado a una imagen. Imaginemos ahora que queremos agregar la siguiente funcionalidad a nuestro programa:

- Cada vez que se presiona la tecla "backspace" se debe borrar la estrella más reciente. Si no había estrellas en el cielo, entonces no hace nada.

Observemos que la imagen no permite identificar por sí misma cuál es la estrellas más reciente, por lo tanto debemos pensar en otro estado. Necesitamos que el estado lleve un registro de todas las coordenadas donde hay estrellas, convenientemente ordenadas de la más reciente a la más antigua (ya veremos por qué). Las listas son ideales para esta tarea, por lo tanto podemos considerar el siguiente diseño de datos:

; Un estado es una List(posn)
; que representa las coordenadas donde hay estrellas,
; ordenadas de la más reciente a la más antigua.

Modifique su programa para manejar la nueva representación para un estado. Tenga en cuenta los siguientes puntos.

- El estado inicial es empty.

- La función interpretar toma una lista de coordenadas y debe devolver la imagen que resuelta de dibujar sobre el cielo vacío una estrella en cada coordenada de la lista, con su respectivo color y tamaño.

- Cada vez que se hace click sobre la imagen, el manejador del mouse debe agregar la coordenada del click al inicio de la lista.

- El manejador del teclado debe volver al estado inicial si se presiona la barra espaciadora.

- Por último, modifique el manejador del teclado para que, cada vez que se presione la tecla "backspace", se borre el elemento inicial de la lista siempre que sea posible. De lo contrario, el estado no se debe modificar.

- Piense qué cambios serían necesarios en el manejador del mouse y del teclado si, por el contrario, las coordenadas se guardasen en la lista de la más antigua a la más reciente, ¿cuál implementación le parece más sencilla?

Si prestamos atención, lo único que nuestro programa necesita de la lista es saber si está vacía, agregar un nuevo elemento y sacar el elemento más reciente. Esta abstracción es de hecho tan habitual en ciencias de la computación que tiene su propio nombre: "pila". Una de las maneras más habitual de implementar pilas es mediante listas, como lo hicimos nosotros. Más adelante en la carrera estudiarán pilas con mayor profundidad
|#
