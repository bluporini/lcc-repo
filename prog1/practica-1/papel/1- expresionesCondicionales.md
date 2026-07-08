# Expresiones condicionales

## Condicional simple

### Ejercicio 1

¿Todas las condiciones dadas por estructuras `if` son posibles?

Analice en cada ítem la expresión condicional propuesta y complete la tabla asociada según corresponda.

Para cada resultado en la tabla, debe completar qué valores deberían asumir las condiciones (`<cond A>`, `<cond B>`, etc.) para que la expresión reduzca al mismo.

En el caso en que, independientemente de los valores de las condiciones, la expresión nunca pueda reducir al resultado, debe marcar `%` en la columna **Nunca**.

Tenga en cuenta que en algunos casos el valor de una condición ha sido fijado y no puede ser modificado.


a)

```scheme
(if (and <cond A> <cond B>)
    "resultado 1"
    (if (not <cond B>)
        "resultado 2"
        "resultado 3"))
```

| Reduce a      | Nunca | `<cond A>` | `<cond B>` |
|---------------|--------|------------|------------|
| "resultado 1" |        |            |            |
| "resultado 2" |        |            |            |
| "resultado 3" |        |            |            |

Use #true, #false o indistinto para completar.

b)

```scheme
(if (and <cond A> <cond B>)
    (if (not <cond B>)
        "resultado 1"
        "resultado 2")
    "resultado 3")
```

| Reduce a      | Nunca | `<cond A>` | `<cond B>` |
|---------------|--------|------------|------------|
| "resultado 1" |        |            |            |
| "resultado 2" |        |            |            |
| "resultado 3" |        |            | `#true`    |


c)

```scheme
(if (not (or <cond A> <cond B>))
    (if (and <cond B> <cond C>)
        "resultado 1"
        (if (not <cond C>)
            "resultado 2"
            (if <cond A>
                "resultado 3"
                "resultado 4")))
    "resultado 5")
```

| Reduce a      | Nunca | `<cond A>` | `<cond B>` | `<cond C>` |
|---------------|--------|------------|------------|------------|
| "resultado 1" |        |            |            |            |
| "resultado 2" |        |            |            |            |
| "resultado 3" |        |            |            |            |
| "resultado 4" |        |            |            |            |
| "resultado 5" |        |            |            | `#true`    |

--- 

### Ejercicio 2

# ¿Son necesarias tantas estructuras `if`?

Observe las siguientes expresiones condicionales. En cada caso debe indicar si es posible reescribir la expresión reduciendo la cantidad de estructuras `if`. En caso afirmativo, reescríbala con la cantidad mínima de `if` necesarios.

**Nota:** en algunos casos es posible reescribir la expresión sin ningún `if`. Analice qué tienen de particular esos casos.


a)

```scheme
(if (or (= (modulo x 5) 0) (> x 15))
    #t
    #f)
```

b)

```scheme
(if (even? x)
    (if (> x 3) #t #f)
    #f)
```

c)

```scheme
(if (even? x)
    (if (> x 3)
        #t
        (if (< x 0) #t #f))
    #f)
```

d)

```scheme
(if (< x 15)
    (if (odd? x)
        (* x 3)
        x)
    (if (even? x)
        x
        (* x 3)))
```

e)

```scheme
(if (> x 100)
    (if (= (modulo x 3) 0)
        x
        (if (= (modulo x 7) 0)
            x
            (+ x 1)))
    (if (even? x)
        (+ x 1)
        (- x 1)))
```

---

### Ejercicio 3

Considere la función `func`.

```
(define (func a b)
(if (and (< a b) (< b 10) (a < 15))
(* a b)
(if (or (< a b) (> a 10) ) 0 1)
) )
;-------------------------------------------------------------------------
```

Observe la siguiente evaluación paso a paso. Cada paso de reducción consiste en una expresión que precede a `==<por ...>` y una que sigue. Al lado de cada paso hay una casilla y un número que lo identifica. Analice cada paso de reducción en forma individual (sin importar si se arrastra error) y marque una cruz `%` en caso de que el paso sea incorrecto. En tal caso, escriba el número identificador del paso y la expresión correcta a la que reduce la expresión precedente.

```scheme
(func 13 20)

(1) ==<por def. func>
(if (and (<13 20) (<20 10) (13 <15))
    (* 13 20)
    (if (or (<13 20) (>13 10))
        0
        1))

(2) ==<por def. de * >
(if (and (<13 20) (<20 10) (13 <15))
    260
    (if (or (<13 20) (>13 10))
        0
        1))

(3) ==<por def. de < >
(if (and #t (<20 10) (13 <15))
    260
    (if (or (<13 20) (>13 10))
        0
        1))

(4) ==<por def. de < >
(if (and #t #f (13 <15))
    260
    (if (or (<13 20) (>13 10))
        0
        1))

(5) ==<por def. de < >
(if (and #t #f #t)
    260
    (if (or (<13 20) (>13 10))
        0
        1))

(6) ==<por def. de and >
(if #f
    260
    (if (or (<13 20) (>13 10))
        0
        1))

(7) ==<por def. de if >
(if (or (<13 20) (>13 10))
    0
    1)

(8) ==<por def. de < >
(if (or #t (>13 10))
    0
    1)

(9) ==<por def. de > >
(if (or #t #f)
    0
    1)

(10) ==<por def. de or >
(if #t
    0
    1)

(11) ==<por def. de if >
0
```

## Condicional múltiple

### Ejercicio 4

Reescriba la expresión del Ejercicio. 2.e) utilizando condición múltiple.