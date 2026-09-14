-- Práctica 3

{- ==================================================================================
Ejercicio 1

El modelo de color RGB es un modelo aditivo que tiene al rojo, verde y azul como 
colores primarios. Cualquier otro color se expresa en términos de los porcentajes 
de cada uno estos tres colores que es necesario combinar en forma aditiva para 
obtenerlo. Dichas proporciones caracterizan a cada color de manera biunívoca, por lo 
que usualmente se utilizan estos valores como representación de un color.

Deﬁnir un tipo Color en este modelo y una función mezclar que permita obtener 
el promedio componente a componente entre dos colores.
=================================================================================== -}

data Color = Color Float Float Float -- Color es rojo verde azul 
  deriving Show                      -- Para imprimir los colores (no es necesario)

-- mezclar
-- Dados dos colores de tipo Color, mezcla los colores retornarno un nuevo color
-- que es el promedio de los colores.
--
-- input: Color
--        Color
-- output: Color


mezclar :: Color -> Color -> Color
mezclar (Color r1 v1 a1) (Color r2 v2 a2) = 
            Color ((r1 + r2) /2)
                ((v1 + v2) /2)
                ((a1 + a2) /2)

{- ==================================================================================
Ejercicio 2

Consideremos un editor de líneas simple. Supongamos que una Línea es una secuencia 
de caracteres c1, c2, ..., cn junto con una posición p, siendo 0 <= p <= n, llamada 
cursor (consideraremos al cursor a la derecha de un caracter que será borrado o 
insertado, es decir como el cursor de la mayoría de los editores). Se requieren las
siguientes operaciones sobre líneas:

vacía    :: Línea
moverIzq :: Línea -> Línea
moverDer :: Línea -> Línea
moverIni :: Línea -> Línea
moverFin :: Línea -> Línea
insertar :: Char -> Línea -> Línea
borrar   :: Línea -> Línea

La descripción informal es la siguiente: 

(1) la constante vacía denota la línea vacía, 
(2) la operación moverIzq mueve el cursor una posición a la izquierda (siempre que ello 
sea posible), 
(3) análogamente para moverDer, 
(4) moverIni mueve el cursor al comienzo de la línea, 
(5) moverFin mueve el cursor al ﬁnal de la línea, 
(6) la operación borrar elimina el caracterer que se encuentra a la izquierda del 
cursor, 
(7) insertar agrega un  caracter en el lugar donde se encontraba el cursor, dejando 
al caracter insertado a su izquierda.

Deﬁnir un tipo de datos Línea e implementar las operaciones dadas.
=================================================================================== -}


-- Como una sucesión de caracteres la podemos ver como un String, podemos definir Linea
-- como el siguiente tipo donde el primer String guarda los caracteres a la izquierda 
-- del cursor y el segundo guarda los caracteres a la derecha del cursor

data Linea = Linea String String

-- Definimos la Lista vacía como la Linea que está definida por dos String vacios.

vacia :: Linea
vacia = Linea "" ""

-- moverIzq 
-- Mueve el cursor una posición a la izquierda (siempre que sea posible)
--
-- input: Linea
-- output: Linea

moverIzq :: Linea -> Linea
moverIzq (Linea "" ys) = Linea "" ys
moverIzq (Linea xs ys) = Linea (init xs) (last xs : ys) 

-- moverDer 
-- Mueve el cursor una posición a la derecha (siempre que sea posible)
--
-- input: Linea
-- output: Linea

moverDer :: Linea -> Linea
moverDer (Linea xs "") = Linea xs ""
moverDer (Linea xs (y : ys)) = Linea (xs ++ [y]) ys

-- moverIni 
-- Mueve el cursor al comienzo de la línea
-- input: Linea
-- output: Linea

moverIni :: Linea -> Linea
moverIni (Linea xs ys) = (Linea "" (xs ++ ys))

-- moverFin 
-- Mueve el cursor al ﬁnal de la línea
--
-- input: Linea
-- output: Linea

moverFin :: Linea -> Linea
moverFin (Linea xs ys) = (Linea (xs ++ ys) "")

-- insertar 
-- Agrega un caracter en el lugar donde se encontraba el cursor
-- dejando  al caracter insertado a su izquierda
-- 
-- input: Char
--        Linea
-- output: Linea

insertar :: Char -> Linea -> Linea
insertar c (Linea xs ys) = Linea (xs ++ [c]) ys

-- borrar 
-- Elimina el caracterer que se encuentra a la izquierda del cursor 
--
-- input: Linea
-- output: Linea

borrar :: Linea -> Linea
borrar (Linea "" ys) = (Linea "" ys)
borrar (Linea xs ys) = Linea (init xs) ys

{- ==================================================================================
Ejercicio 3

Dado el tipo de datos

data CList a = EmptyCL | CUnit a | Consnoc a (CList a) a

a) Implementar las operaciones de este tipo algebraico teniendo en cuenta que:

- Las funciones de acceso son headCL, tailCL, isEmptyCL, isCUnit.
- headCL y tailCL no están deﬁnidos para una lista vacía.
- headCL toma una CList y devuelve el primer elemento de la misma (el de más a la 
  izquierda).
- tailCL toma una CList y devuelve la misma sin el primer elemento.
- isEmptyCL aplicado a una CList devuelve True si la CList es vacía (EmptyCL) o 
  False en caso contrario.
- isCUnit aplicado a una CList devuelve True sii la CList tiene un solo elemento 
  (CUnit a) o False en caso contrario.

b) Deﬁnir una función reverseCL que toma una CList y devuelve su inversa.
c) Deﬁnir una función inits que toma una CList y devuelve una CList con todos 
los posibles inicios de la CList.
d) Deﬁnir una función lasts que toma una CList y devuelve una CList con todas 
las posibles terminaciones de la CList.
e) Deﬁnir una función concatCL que toma una CList de CList y devuelve la CList con 
todas ellas concatenadas
=================================================================================== -}

-- Definimos el tipo de dato CList

data CList a = EmptyCL | CUnit a | Consnoc a (CList a) a

-------------------------------------------------------------------------------------
-- item a

-- headCL
-- Dada una CList, retorna el elemento de más a la izquierda.
--
-- input: CList
-- output: Elemento de CList

headCL :: CList a -> a
headCL EmptyCL = error "Empty CList"
headCL (CUnit x) = x
headCL (Consnoc x _ _) = x

-- tailCL
-- Dada una CList, retorna la CList sin el elemento de más a la
-- izquierda.
--
-- input: CList
-- output: CList

tailCL :: CList a -> CList a
tailCL EmptyCL = error "Empty CList"
tailCL (CUnit _) = EmptyCL
tailCL (Consnoc _ EmptyCL y) = CUnit y
tailCL (Consnoc _ l y) = Consnoc (headCL l) (tailCL l) y

-- isEmptyCL
-- Retorna True si la CList es vacía y False en caso contrario.
--
-- input: CList
-- output: Bool

isEmptyCL :: CList a -> Bool
isEmptyCL EmptyCL = True
isEmptyCL _ = False

-- isCUnit
-- Retorna True si la CList es un singulete y False en caso contrario.
--
-- input: CList
-- output: Bool

isCUnit :: CList a -> Bool
isCUnit (CUnit x) = True
isCUnit _ = False

-------------------------------------------------------------------------------------
-- item b

-- reverseCL
-- Retorna la CList en orden inverso
-- 
-- input: CList
-- output: CList

reverseCL :: CList a -> CList a
reverseCL EmptyCL = EmptyCL
reverseCL (CUnit x) = (CUnit x)
reverseCL (Consnoc x l y) = (Consnoc y (reverseCL l) x)

-------------------------------------------------------------------------------------
-- item c

-- ultimoCL 
-- Devuelve el último elemento de una lista
--
-- Input: CList
-- output: Último elemento de la CList

ultimoCL :: CList a -> a
ultimoCL EmptyCL = error "Empty CList"
ultimoCL (CUnit x) = x
ultimoCL (Consnoc _ _ y) = y

-- medioCL 
-- Retorna la lista sin los elementos inicial y final
--
-- input: CList
-- output: CList

medioCL :: CList a -> CList a
medioCL EmptyCL = EmptyCL
medioCL (CUnit x) = EmptyCL
medioCL (Consnoc _ l _) = l

-- agregarInicio 
-- Agrega un elemento al principio de cada CList dentro de una CList
-- 
-- input: Elemento a agregar
--        CList
-- output: CList(CList)

agregarInicio :: a -> CList (CList a) -> CList (CList a)
agregarInicio e EmptyCL = EmptyCL
agregarInicio e (CUnit x) = (CUnit (Consnoc e (medioCL x) (ultimoCL x)))
agregarInicio e (Consnoc x l y) = 
                    (Consnoc (Consnoc e (medioCL x) (ultimoCL x)) 
                              (agregarInicio e l) 
                              (Consnoc e (medioCL y) (ultimoCL y)))

-- inits
-- devuelve una CList con todos las posibles inicios de la CList.
--
-- input: CList
-- output: CList(CList)

inits :: CList a -> CList (CList a)
inits EmptyCL = EmptyCL
inits (CUnit x) = (CUnit (CUnit x))
inits (Consnoc x l y) = (Consnoc (CUnit x) 
                                  (agregarInicio x (inits l)) 
                                  (Consnoc x l y))

-------------------------------------------------------------------------------------
-- item d

-- agregarFinal 
-- Agrega un elemento al final de cada CList dentro de una CList
--
-- input: Elemento a agregar
--        CList(CList)
-- output: CList(CList)

agregarFinal :: a -> CList (CList a) -> CList (CList a)
agregarFinal e EmptyCL = EmptyCL
agregarFinal e (CUnit x) = (CUnit (Consnoc (headCL x) (medioCL x) e))
agregarFinal e (Consnoc x l y) = 
                    (Consnoc (Consnoc (headCL x) (medioCL x) e) 
                              (agregarFinal e l) 
                              (Consnoc (headCL y) (medioCL y) e))

-- lasts
-- devuelve una CList con todas las posibles terminaciones de la CList.
--
-- input: CList
-- output: CList(CList)

lasts :: CList a -> CList (CList a)
lasts EmptyCL = EmptyCL
lasts (CUnit x) = (CUnit (CUnit x))
lasts (Consnoc x l y) = (Consnoc (CUnit y) 
                                  (agregarFinal y (lasts l)) 
                                  (Consnoc x l y))

-------------------------------------------------------------------------------------
-- item e

-- concatenar
-- Devuelve el resultado de contatenar dos elementos de tipo CList.
--
-- input: CList
--        CList
-- output: CList

concatenar :: CList a -> CList a -> CList a
concatenar l EmptyCL = l
concatenar EmptyCL l = l 
concatenar (CUnit e) (CUnit f) = (Consnoc e EmptyCL f)
concatenar (CUnit e) (Consnoc x l y) = (Consnoc e (concatenar (CUnit x) l) y)
concatenar (Consnoc x l y) (CUnit f) = (Consnoc x (concatenar l (CUnit y)) f)
concatenar (Consnoc x l y) (Consnoc e w f) = 
                        (Consnoc x (concatenar (concatenar l (CUnit y)) 
                                                (concatenar (CUnit e) w)) 
                                  f)

-- concatCL
-- Dada una CList de CList, retorna la CList obtenida de concatenar todas las
-- CList contenidas en la CList de entrada.
--
-- input CList(CList)
-- output: CList

concatCL :: CList (CList a) -> CList a
concatCL (CUnit e) = e
concatCL (Consnoc x l y) = concatenar x (concatenar (concatCL l) y)

{- ==================================================================================
Ejercicio 4

Deﬁna un evaluador eval :: Exp -> Int para el siguiente tipo algebraico:

data Exp = Lit Int | Add Exp Exp | Sub Exp Exp | Prod Exp Exp | Div Exp Exp
=================================================================================== -}

data Exp = Lit Int | Add Exp Exp | Sub Exp Exp | Prod Exp Exp | Div Exp Exp

-- eval
-- Evaluador de Exp.
--
-- input: Exp
-- output: Int

eval :: Exp -> Int
eval (Lit n) = n
eval (Add e1 e2) = (eval e1) + (eval e2)
eval (Sub e1 e2) = (eval e1) - (eval e2)
eval (Prod e1 e2) = (eval e1) * (eval e2)
eval (Div e1 e2) = (eval e1) `div` (eval e2)

{- ==================================================================================
Ejercicio 5

La notación polaca inversa o RPN (del inglés Reverse Polish Notation) es una manera 
alternativa de escribir expresiones matemáticas, en la cual los operadores se escriben 
luego de los operandos, es decir, usando notación posfija. Por ejemplo, la suma de los 
enteros 3 y 5, que con notación infija notamos 3 + 5, en RPN se escribe 3 5 +.

La siguiente tabla muestra más ejemplos de expresiones aritméticas escritas con notación 
infija y posfija:

| Notación infija   | Notación polaca inversa |
|-------------------|-------------------------|
| (2 + 3) * 5       | 2 3 + 5 *               |
| 15 / (9 - 4)      | 15 9 4 - /              |
| (3 - 1) * (2 + 4) | 3 1 - 2 4 + *           |
| 8 + (5 - 3) * 3   | 8 5 3 - 3 * +           |


Para evaluar una expresión escrita en RPN, podemos usar un stack (o pila). Recorremos 
la expresión de izquierda a derecha.

- Cada vez que encontramos un número, lo apilamos.
- Cada vez que encontramos un operador:
  - retiramos los dos números que están en la cima de la pila,
  - aplicamos el operador,
  - apilamos el resultado.

Si la expresión está bien formada, al finalizar el recorrido debe quedar un único número 
en la pila, que representa el resultado de la expresión.

Una de las ventajas de esta notación es que elimina la necesidad del uso de paréntesis y 
de reglas de precedencia de operadores, ya que el proceso de apilamiento determina el 
orden en que deben computarse las operaciones.

a) Defina una función: parseRPN :: String -> Exp que, dado un String que representa 
una expresión escrita en RPN, construya un elemento del tipo Exp (presentado en el 
ejercicio 4) correspondiente a la expresión dada. Por ejemplo:

parseRPN "8 5 3 - 3 * +" = Add (Lit 8) (Prod (Sub (Lit 5) (Lit 3)) (Lit 3))

Ayuda: para implementar parseRPN puede seguir un algoritmo similar al utilizado 
para evaluar expresiones RPN. En lugar de evaluar las expresiones, debe construir 
un valor de tipo Exp.

b) Defina una función evalRPN :: String -> Int para evaluar expresiones aritméticas 
escritas en RPN. Por ejemplo:

evalRPN "8 5 3 - 3 * +" = 14

Ayuda: use las funciones parseRPN y eval definidas anteriormente.
=================================================================================== -}

-- Definimos un tipo de dato ST que representa un String y un stack que contiene
-- elementos de tipo Exp que representamos como una lista.

data ST = ST String [Exp]

-- parserStack
-- Función auxiliar de parseRPN.
-- Dado un ST que contiene un String y una pila (lista) de Exp, retorna un EXP 
-- que se obtiene del primer elemento de la pila luego de construir la expresión
-- RPN a partir del String e ir guardando en la pila.
--
-- input: ST
-- output: Exp

parserStack :: ST -> Exp
parserStack (ST s l)
          | s == "" = head l
          | (head s) == '+' =
                parserStack (ST (tail s)
                                ((Add (head (tail l)) (head l)) : (tail (tail l))))
          | (head s) == '-' =
                parserStack (ST (tail s)
                                ((Sub (head (tail l)) (head l)) : (tail (tail l))))
          | (head s) == '*' =
                parserStack (ST (tail s)
                                ((Prod (head (tail l)) (head l)) : (tail (tail l))))
          | (head s) == '/' =
                parserStack (ST (tail s)
                                ((Div (head (tail l)) (head l)) : (tail (tail l))))
          | (head s) == ' ' = parserStack (ST (tail s) l)
          | otherwise = parserStack (ST (tail s) ((Lit (read [(head s)])) : l))

-- parseRPN
-- Dado un String que representa una expresiṕn RPN, retorna el Exp que representa
-- esta expresión.
--
-- input: String
-- output: Exp

parseRPN :: String -> Exp
parseRPN s = parserStack (ST s [])

-- evalRPN
-- Evalúa la expresión RPN dada como String.
--
-- input: String
-- output: Int

evalRPN :: String -> Int
evalRPN s = eval (parseRPN s)

{- ==================================================================================
Ejercicio 6

a) Considere el evaluador eval :: Exp → Int del ejercicio 4. ¿Cómo maneja los errores 
de división por 0?
b) Deﬁna un evaluador seval :: Exp → Maybe Int para controlar los errores de 
división por 0.
=================================================================================== -}

-- item a

-- La función eval maneja mal la división por cero ya que no chequea que el divisor
-- sea no nulo. Retorna error.

-------------------------------------------------------------------------------------
-- item b

-- seval
-- Evaluador de la clase Exp que controla el error de la división por cero por medio
-- del tipo Maybe Int.
--
-- input: Exp
-- output: Int | error

seval :: Exp -> Maybe Int
seval (Lit n) = Just n
seval (Add e1 e2) =
  case seval e1 of
    Nothing -> Nothing
    Just n1 ->
      case seval e2 of
        Nothing -> Nothing
        Just n2 -> Just (n1 + n2)
seval (Sub e1 e2) = 
  case seval e1 of
    Nothing -> Nothing
    Just n1 ->
      case seval e2 of
        Nothing -> Nothing
        Just n2 -> Just (n1 - n2)
seval (Prod e1 e2) =
  case seval e1 of
    Nothing -> Nothing
    Just n1 ->
      case seval e2 of
        Nothing -> Nothing
        Just n2 -> Just (n1 + n2)
seval (Div e1 e2) =
  case seval e1 of
    Nothing -> Nothing
    Just n1 ->
      case seval e2 of
        Nothing -> Nothing
        Just 0 -> Nothing
        Just n2 -> Just (n1 `div` n2)

