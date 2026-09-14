-- Práctica 4

{- =================================================================================
Ejercicio 1

Si un árbol binario es dado como un nodo con dos subárboles idénticos se puede aplicar 
la técnica sharing para que los subárboles sean representados por el mismo árbol. 
Deﬁnir las siguientes funciones de manera que se puedan compartir la mayor cantidad 
posible de elementos de los árboles creados:

a) completo :: a -> Int -> Tree a, tal que dado un valor x de tipo a y un entero d, 
crea un árbol binario completo de altura d con el valor x en cada nodo.

b) balanceado :: a -> Int -> Tree a, tal que dado un valor x de tipo a y un entero n, 
crea un árbol binario balanceado de tamaño n, con el valor x en cada nodo.
================================================================================== -}

-- Definimos el tipo Tree que representa un árbol binario.

data Tree a = Empty | Node (Tree a) a (Tree a)

-- item a

-- completo
-- Crea un Tree completo con todos sus nodos iguales utilizando la técnica de sharing.
--
-- input: x valor a poner en los nodos del Tree
--        d altura del Tree
-- output: Tree
          
completo :: a -> Int -> Tree a
completo x 0 = Node Empty x Empty
completo x d = let t = (completo x (d-1)) in (Node t x t)

-- n es la cantidad de nodos del árbol. Sin contar la raíz, se tienen
-- n-1 nodos a generar.

--------------------------------------------------------------------------------------

-- balanceado
-- Crea un árbol balanceado con todos sus nodos iguales utilizando la técnica de sharing.
--
-- input: x valor a poner en los nodos del Tree
--        n cantidad de nodos
-- output: Tree

balanceado :: a -> Int -> Tree a
balanceado _ 0 = Empty
balanceado x n = if izq == der 
                  then 
                    let t = balanceado x izq 
                    in Node t x t
                  else
                    Node (balanceado x izq) x (balanceado x der)
                where
                  m = n - 1
                  izq = m `div` 2
                  der = m - izq

{- =================================================================================
Ejercicio 2

Deﬁnir las siguientes funciones sobre árboles binarios de búsqueda (bst):

1. maximum :: Ord a => BST a -> a, que calcula el máximo valor en un bst.

2. checkBST :: Ord a => BST a -> Bool, que chequea si un árbol binario es un bst.

3. splitBST :: Ord a => BST a -> a -> (BST a, BST a), que dado un árbol bst t y un 
elemento x, devuelva una tupla con un bst con los elementos de t menores o iguales 
a x y un bst con los elementos de t mayores a x.

4. join :: Ord a => BST a -> BST a -> BST a, que una los elementos dos árboles bst 
en uno.
================================================================================== -}

-- Decimos que t es un BST si: 
-- o bien t es una hoja,
-- o bien t es un Nodo l x r , y se cumple que
--   - l y r son árboles binarios de búsqueda, y
--   - si y es una clave en algún nodo de l entonces y <= x.
--   - Si y es una clave en algún nodo de r entonces x < y.

-- Implementamos el tipo 

data BST a = Hoja | Nodo (BST a) a (BST a)
  deriving Show

-- junto con las funciones dadas en teoría

-- insertBST
-- Inserta un elemento a en un BST de modo que el árbol resultante
-- sea un BST.
--
-- input: a elemento a insertar
--        BST
-- output: BST

insertBST :: (Ord a) => a -> BST a -> BST a
insertBST a Hoja = Nodo Hoja a Hoja
insertBST a (Nodo l b r)
  | a <= b = Nodo (insertBST a l) b r
  | otherwise = Nodo l b (insertBST a r)

-- member
-- Determina si un elemento pertenece a un BST.
--
-- input: a elemento
--        BST
-- output: Bool

member :: Ord a => a -> BST a -> Bool
member a Hoja = False
member a (Nodo l b r ) 
  | a == b = True
  | a < b = member a l
  | a > b = member a r

-- inorder
-- Retorna una lista con los elementos de un BST ordenados segón inorder.
--
-- input: BST
-- output: Lista

inorder :: BST a -> [a]
inorder Hoja = [ ]
inorder (Nodo l x r ) = inorder l ++ [x] ++ inorder r

-- minimimBST
-- Calcula el elemento mínimo de un BST.
--
-- input: BST
-- output: Elemento de BST

minimumBST :: Ord a => BST a -> a
minimumBST (Nodo Hoja x _) = x
minimumBST (Nodo l _ _) = minimumBST l

-- deleteBST
-- Elimina un elemento de un BST si este existe en el BST. Caso contrario,
-- retorna el BST sin modificaciones.
--
-- input: Elemento a borrar
--         BST
-- output: BST

deleteBST :: (Ord a) => a -> BST a -> BST a
deleteBST _ Hoja = Hoja
deleteBST z (Nodo l b r)
  | z < b = Nodo (deleteBST z l) b r
  | z > b = Nodo l b (deleteBST z r)
deleteBST z (Nodo Hoja b Hoja) | z == b = Hoja
deleteBST z (Nodo Hoja b r) | z == b = r
deleteBST z (Nodo l b Hoja) | z == b = l
deleteBST z (Nodo l b r)
  | z == b =
      let y = maximumBST l
      in Nodo (deleteBST y l) y r

-------------------------------------------------------------------------------
-- item 1

-- maximumBST
-- Calcula el elemento máximo de un BST
-- 
-- input: BST
-- output: Elemento máximo del BST

maximumBST :: Ord a => BST a -> a
maximumBST (Nodo _ x Hoja) = x
maximumBST (Nodo _ _ r) = maximumBST r

-------------------------------------------------------------------------------
-- item 2

-- checkBST
-- Chequea si un árbol (de tipo BST) es efectivamente un BST.
--
-- input: BST
-- output: Bool

checkBST :: Ord a => BST a -> Bool
checkBST Hoja = True
checkBST (Nodo Hoja _ Hoja) = True
checkBST (Nodo Hoja x r) = x < (minimumBST r)
checkBST (Nodo l x Hoja) = (maximumBST l) <= x
checkBST (Nodo l x r) = if ((maximumBST l) <= x) && (x < (minimumBST r))
                          then
                            (checkBST l) && (checkBST r)
                          else
                            False
                            
-------------------------------------------------------------------------------
-- item 3

-- splitBST
-- Dado un elemento Ord, divide un BST en dos BST de modo que el primero de
-- ellos tenga todos sus nodos menores al elemento de entrada y el segundo
-- tenga todos sus elementos mayores a este.
--
-- input: BST
--        Elemento de Ord
-- output: (BST, BST)

splitBST :: Ord a => BST a -> a -> (BST a, BST a)
splitBST Hoja v = (Hoja, Hoja)
splitBST (Nodo l x r) v 
    | x == v = (Nodo l x Hoja, r)
    -- si la raíz es el valor de entrada, cortamos el subárbol
    -- derecho.
    | x <= v = 
              let (r1, r2) = splitBST r v 
              in (Nodo l x r1, r2)
    -- r1 contiene los elementos de r que son <= v.
    -- r2 contiene los elementos de r que son > v.
    -- Como l y x son <= v, forman junto con r1 el primer BST.
    | otherwise = 
                  let (l1, l2) = splitBST l v 
                  in (l1, (Nodo l2 x r))
    -- l1 contiene los elementos de l que son <= v.
    -- l2 contiene los elementos de l que son > v.
    -- Como x y todo r son > v, forman junto con l2 el segundo BST. 

-------------------------------------------------------------------------------
-- item 4

-- join
-- Dados dos BST, los une en un nuevo BST.
--
-- input: BST
--        BST
-- output: BST

join :: Ord a => BST a -> BST a -> BST a
join Hoja t = t
join t Hoja = t
join t1@(Nodo l1 x1 r1) t2@(Nodo l2 x2 r2) 
            | x1 == x2 = (Nodo (join l1 l2) x1 (join r1 r2))
            -- Como las raices son iguales, solo unimos los subárboles
            -- izquierdos y derechos.
            | x1 < x2 = let (t21, t22) = splitBST t2 x1
                        in (Nodo (join t21 l1) x1 (join t22 r1))
            -- Fijemos x1. Dividimos el arbol t2 en dos subárboles
            -- t21 y t22 cuyos nodos son menores o iguales y mayores
            -- que x2, respectivamente. Luego, unimos t21 con l1 y
            -- t22 con r1. Estos son BST y podemos definir otro BST
            -- con raíz x1 y lados izquierdos y derecho definidos por
            -- las uniones anteriores.
            | otherwise = let (t11, t12) = splitBST t1 x2
                          in (Nodo (join t11 l2) x2 (join t12 r2))
            -- De manera análoga al caso x1 > x2.

-------------------------------------------------------------------------------
-- ejemplos

bstBalanceado :: BST Int
bstBalanceado =
    Nodo
        (Nodo
            (Nodo Hoja 1 Hoja)
            2
            (Nodo Hoja 3 Hoja))
        4
        (Nodo
            (Nodo Hoja 5 Hoja)
            6
            (Nodo Hoja 7 Hoja))

bstNoBalanceado :: BST Int
bstNoBalanceado =
    Nodo Hoja 1
        (Nodo Hoja 2
            (Nodo Hoja 3
                (Nodo Hoja 4 Hoja)))

noBST :: BST Int
noBST =
    Nodo
        (Nodo
            Hoja
            4
            (Nodo Hoja 10 Hoja))
        8
        (Nodo Hoja 12 Hoja)

{- =================================================================================
Ejercicio 3

La definición de member dada en teoría (la cual determina si un elemento está en un 
bst) realiza en el peor caso 2∗d comparaciones, donde d es la altura del árbol. Dar 
una definición de member que realice a lo sumo d+1 comparaciones. Para ello definir 
member en términos de una función auxiliar que tenga como parámetro el elemento
candidato, el cual puede ser igual al elemento que se desea buscar (por ejemplo, el 
último elemento para el cual la comparación de a <= b retornó True) y que chequee que 
los elementos son iguales sólo cuando llega a una hoja del árbol.
================================================================================== -}

-- auxMember
-- Determina si un elemento pertenece a un BST usando una entrada auxiliar v
-- que es el mejor candidado a ser x dentro de BST.
--
-- input: x elemento que queremos determinar si pertenece al BTS
--        v elemento candidato.
--        BST 
-- output: True si x pertenece a BST
--         False si x no pertenece a BST

auxMember :: Ord a => a -> a -> BST a -> Bool 
auxMember x v Hoja = x == v
auxMember x v (Nodo l n r) = if x <= n 
                              then 
                                auxMember x n l  
                              else
                                auxMember x v r

-- member2
-- Implementación de member que utiliza una función auxiliar.
-- Determina si un elemento pertenece a un BST
-- 
-- input: Elemento
--        BST
-- output: Bool

member2 :: Ord a => a -> BST a -> Bool
member2 x Hoja = False
member2 x t@(Nodo l n r) = auxMember x n t 

{- =================================================================================
Ejercicio 4

La función insert dada en teoría para insertar un elemento en un rbt puede optimizarse 
eliminando comparaciones innecesarias hechas por la función balance. Por ejemplo, en la 
definición de la función ins cuando se aplica balance sobre el resultado de aplicar 
insert x sobre el subárbol izquierdo (l) y el subárbol derecho (r), los casos de balance
para testear que se viola el invariante 1 en el subárbol derecho no son necesarios dado 
que r es un rbt.

a) Definir dos funciones lbalance y rbalance que chequeen que el invariante 1 se cumple 
en los subárboles izquierdo y derecho respectivamente.

b) Reemplazar las llamadas a balance en ins por llamadas a alguna de estas dos 
funciones.
================================================================================== -}

-- Un "Red-Black Trees" es un árbol binario de búsqueda con nodo “coloreados” rojos
-- o negros, que definimos como el tipo de dato:

data Color = R | B

data RBT a = E | T Color (RBT a) a (RBT a)

-- que además se cumplen las siguiente invariantes:

-- INV1 Ningún nodo rojo tiene hijos rojos.

-- INV2 Todos los caminos de la raíz a una hoja tienen el mismo número de nodos 
-- negros (altura negra).

-- Consideremos la función:

-- balance 
-- Dada una configuraciones de violación de invariante en un RBT, cambia
-- la configuración de modo que lo resultante sea un RBT.
--
-- input: RBT
--        Color
--        RBT
-- output: RBT

balance :: Color -> RBT a -> a -> RBT a -> RBT a
balance B (T R (T R a x b) y c) z d = T R (T B a x b) y (T B c z d)
balance B (T R a x (T R b y c)) z d = T R (T B a x b) y (T B c z d)
balance B a x (T R (T R b y c) z d) = T R (T B a x b) y (T B c z d)
balance B a x (T R b y (T R c z d)) = T R (T B a x b) y (T B c z d)
balance c l a r = T c l a r

-- Y la función:

-- insert
-- Inserta un elemento a un RBT.
--
-- input Elemento de tipo Ord
--       RBT
-- output: RBT

insert :: Ord a => a -> RBT a -> RBT a
insert x t = makeBlack (ins x t)
                  where ins x E = T R E x E
                        ins x (T c l y r ) | x < y = balance c (ins x l) y r
                                           | x > y = balance c l y (ins x r )
                                           | otherwise = T c l y r
                        makeBlack E = E
                        makeBlack (T B l x r) = T B l x r

-- ejemplos

ej1RBT :: RBT Int
ej1RBT =
  T B
    (T B
      (T R E 2 E)
      5
      (T R E 7 E))
    10
    (T B
      (T R E 12 E)
      15
      (T R E 18 E))


ej2RBT :: RBT Int
ej2RBT =
  T B
    (T R
      (T B E 5 E)
      10
      (T B E 15 E))
    20
    (T R
      (T B E 25 E)
      30
      (T B E 35 E))


ej3RBT :: RBT Int
ej3RBT =
  T B
    (T B
      (T R E 3 E)
      6
      (T R E 8 E))
    12
    (T B
      (T R E 15 E)
      18
      (T R
        E
        21
        (T B E 24 E)))


ej4RBT :: RBT Int
ej4RBT =
  T B
    (T B
      (T R
        (T B E 1 E)
        3
        (T B E 4 E))
      6
      (T R
        (T B E 8 E)
        9
        (T B E 11 E)))
    15
    (T B
      (T R E 18 E)
      21
      (T R E 25 E))

-------------------------------------------------------------------------------
-- item a

-- La función balance dada en teoría es:

-- lbalance
-- Dada una configuraciones de violación de invariante en un RBT que está en el
-- subárbol a izquierda, cambia la configuración de modo que lo resultante sea 
-- un RBT.
-- 
-- input: Color
--        RBT
--        Elemento
--        RBT
-- output: RBT

lbalance :: Color -> RBT a -> a -> RBT a -> RBT a
lbalance B (T R (T R a x b) y c) z d = T R (T B a x b) y (T B c z d)
lbalance B (T R a x (T R b y c)) z d = T R (T B a x b) y (T B c z d)
lbalance c l a r = T c l a r

-- rbalance
-- Dada una configuraciones de violación de invariante en un RBT que está en el
-- subárbol a derecha, cambia la configuración de modo que lo resultante sea 
-- un RBT.
-- 
-- input: Color
--        RBT
--        Elemento
--        RBT
-- output: RBT

rbalance :: Color -> RBT a -> a -> RBT a -> RBT a
rbalance B a x (T R (T R b y c) z d) = T R (T B a x b) y (T B c z d)
rbalance B a x (T R b y (T R c z d)) = T R (T B a x b) y (T B c z d)
rbalance c l a r = T c l a r

-------------------------------------------------------------------------------
-- item b

-- insert2
-- Inserta un elemento a un RBT. Implementación usando lbalance y rbalance.
--
-- input Elemento de tipo Ord
--       RBT
-- output: RBT

insert2 :: Ord a => a -> RBT a -> RBT a
insert2 x t = makeBlack (ins x t)
                  where ins x E = T R E x E
                        ins x (T c l y r ) | x < y = lbalance c (ins x l) y r
                                           | x > y = rbalance c l y (ins x r )
                                           | otherwise = T c l y r
                        makeBlack E = E
                        makeBlack (T B l x r) = T B l x r

{- =================================================================================
Ejercicio 5

Los árboles 1-2-3 son árboles binarios de búsqueda donde los nodos pueden guardar 
múltiples valores y tener entre 2 y 4 hijos. Específicamente, en un árbol 1-2-3 los 
nodos internos son de la forma:

2-node : Contienen un valor y dos hijos.
3-node : Contienen dos valores y tres hijos.
4-node : Contienen tres valores y cuatro hijos.

1. Definir un tipo de datos que represente árboles 1-2-3.
2. Definir una función que transforme red-black trees en árboles 1-2-3. Paralelizar 
   cuando sea posible.
================================================================================== -}

-- item 1

-- Definimos el tipo Tree123 como sigue:

data Tree123 a = Vacio 
                | Nodo2 a (Tree123 a) (Tree123 a) 
                | Nodo3 a a (Tree123 a) (Tree123 a) (Tree123 a)
                | Nodo4 a a a (Tree123 a) (Tree123 a) (Tree123 a) (Tree123 a)
  deriving Show
  
-- ejemplos

tree123 :: Tree123 Int
tree123 = (Nodo2 1 Vacio (Nodo3 2 3 Vacio Vacio Vacio))

------------------------------------------------------------------------------------
-- item 2

-- transformador
-- Transforma un RBT en un Tree123. Dado un nodo de color B con algún nodo de color
-- R lo transforma en un Nodo2, Nodo3 o Nodo4 dependiendo de la cantidad de nodos
-- R según la siguiente asignación:
-- hijos B B       -> Nodo2
-- hijos R B o B R -> Nodo3
-- hijos R R       -> Nodo4
-- La implementación guarda en los Nodo3 y Nodo4 primero el valor del padre, y luego
-- el de los hijos ordenado de izquierda a derecha de ser necesario.
--
-- input: RBT
-- output: Tree123

transformador :: RBT a -> Tree123 a
transformador E = Vacio
-- caso nodo B con nodo izquierdo R y nodo derecho B
transformador (T B (T R a1 x1 b1) y (T B a2 x2 b2)) =
  Nodo3 y x1 (transformador a1) (transformador b1) (transformador (T B a2 x2 b2))
-- caso nodo B con nodo izquierdo B y nodo derecho R
transformador (T B (T B a1 x1 b1) y (T R a2 x2 b2)) =
  Nodo3 y x1 (transformador (T R a1 x1 b1)) (transformador a2) (transformador b2)
-- caso nodo B con ambos nodos izquierdo y derecho de color R
transformador (T B (T R a1 x1 b1) y (T R a2 x2 b2)) =  
  Nodo4 y x1 x2 (transformador a1) (transformador b1) 
                (transformador a2) (transformador b2)
-- caso nodo B con ambos nodos izquierdo y derecho B
transformador (T B t1 x t2) =
  Nodo2 x (transformador t1) (transformador t2)


{- =================================================================================
Ejercicio 6

Definir una función fromList :: [a] -> Heap a, que cree un leftist heap a partir de 
una lista, convirtiendo cada elemento de la lista en un heap de un solo elemento y 
aplicando la función merge hasta obtener un solo heap. Aplicar la función merge n 
veces, donde n es la longitud de la lista que recibe como argumento la función.
================================================================================== -}

-- Definimos el siguiente tipo de datos

type Rank = Int

data Heap a = Em | N Rank a (Heap a) (Heap a)
  
-- La operación más importante asociada a un Heap es merge:

-- merge
-- Fusiona dos heaps preservando la propiedad de heap.
-- Si uno es vacío, devuelve el otro. Si ambos son no vacíos,
-- compara las raíces, deja la menor como nueva raíz y fusiona
-- recursivamente el subárbol derecho con el otro heap.
--
-- input: Heap
--        Heap
-- output: Heap

merge :: Ord a => Heap a -> Heap a -> Heap a
merge h1 Em = h1
merge Em h2 = h2
merge h1@(N _ x a1 b1) h2@(N _ y a2 b2) =
          if x <= y then makeH x a1 (merge b1 h2)
                    else makeH y a2 (merge h1 b2)
          where
          makeH x a b = if rank a > rank b
                            then N (rank b + 1) x a b
                            else N (rank a + 1) x b a

-- rank
-- Retorna el rango de un Heap
-- input: Heap
-- output: Rank (Int)

rank :: Heap a -> Rank
rank Em = 0
rank (N r _ _ _) = r

-- fromList
-- Crea un leftshit a partir de una lista, convirtiendo cada elemento de la lista 
-- en un heap de un solo elemento y aplicando la función merge hasta obtener un 
-- solo heap.
--
-- input: Lista de elementos ordenados
-- output: Heap

fromList :: Ord a => [a] -> Heap a
fromList [] = Em
fromList (x:xs) = merge (N 1 x Em Em) (fromList xs)

{- =================================================================================
Ejercicio 7

Un pairing heap es un árbol general que satisface el invariante de heap. Para 
implementar pairing heap en Haskell definimos el siguiente tipo de datos:

data PHeaps a = Empty | Root a [PHeaps a]

Definir las siguientes funciones:

1. isPHeap :: Ord a => PHeaps a -> Bool, determina si un árbol es un pairing heap, 
es decir cumple con el invariante de heap.

2. merge :: Ord a => PHeaps a -> PHeaps a -> PHeaps a, que una dos pairing heap. 
Para ello, comparar las raı́ces de ambos árboles y elegir la menor como raíz del 
nuevo heap, agregar el árbol con mayor raı́z como hijo de éste.

3. insert :: Ord a => PHeaps a -> a -> PHeaps, que inserte un elemento en un 
pairing heap. Puede ser útil la función merge.

4. concatHeaps :: Ord a => [PHeaps a] -> PHeaps a, que dada una lista de pairing 
heaps construya otro con los elementos del mismo.

5. delMin :: Ord a => PHeaps a -> Maybe (a, PHeaps a), que dado un pairing heap, 
devuelva si el árbol no es vacío un par con el menor elemento y un pairing heap 
sin éste elemento, o Nothing en otro caso.
================================================================================== -}

-- Para implementar pairing heap en Haskell definimos el siguiente tipo de datos:

data PHeaps a = Emp | Root a [PHeaps a]

-- Consideremos el invariante Heap: todo nodo es menor a todos los valores de 
-- sus hijos

-- ejemplos

ph1 :: PHeaps Int
ph1 = Emp

ph2 :: PHeaps Int
ph2 = Root 5 []

ph3 :: PHeaps Int
ph3 =
    Root 2
      [ Root 5 []
      , Root 7 []
      , Root 9 []
      ]

ph4 :: PHeaps Int
ph4 =
    Root 1
      [ Root 3
          [ Root 6 []
          , Root 8 []
          ]
      , Root 4
          [ Root 10 []
          ]
      , Root 5 []
      ]

noPh1 :: PHeaps Int
noPh1 =
    Root 5
      [ Root 2 []
      ]

noPh2 :: PHeaps Int
noPh2 =
    Root 4
      [ Root 5 []
      , Root 1 []
      ]

------------------------------------------------------------------------------------
-- item 1

-- isHeap 
-- Determina si un árbol es un pairing heap, es decir cumple con el invariante de 
-- heap.
--
-- input: PHeaps
-- output: Bool

isPHeap :: Ord a => PHeaps a -> Bool
isPHeap Emp = True
isPHeap (Root _ []) = True
isPHeap (Root a ((Root v ys):hs)) = 
  (a <= v) && (isPHeap (Root v ys)) && (isPHeap (Root a hs))

------------------------------------------------------------------------------------
-- item 2

-- merge
-- Une dos pairing heap. 
-- 
-- input: PHeaps
--        PHeaps
-- output: PHeaps

merge :: Ord a => PHeaps a -> PHeaps a -> PHeaps a
merge Emp Emp = Emp
merge Emp p = p 
merge p Emp = p
merge (Root r hs) (Root w ts) =
  if r <= w then
    Root r (Root w ys):hs
  else
    Root w (Root r xs):ts

------------------------------------------------------------------------------------
-- item 3

-- insert
-- Inserta un elemento en un pairing heap
--
-- input:PHeaps
--       Elemento
-- output: PHeaps

insert :: Ord a => PHeaps a -> a -> PHeaps
insert Emp x = (Root x [])
insert h x = merge h (Root x []) 

------------------------------------------------------------------------------------
-- item 4

-- concatHeaps
-- Dada una lista de pairing heaps construya otro con los elementos del mismo.
--
-- input: [PHeaps]
-- output: PHeaps

concatHeaps :: Ord a => [PHeaps a] -> PHeaps a 
concatHeaps [] = Emp
concatHeaps [h] = h
concatHeaps (h:hs) = merge h (concatHeaps hs)

------------------------------------------------------------------------------------
-- item 5

-- delMin
-- Dado un pairing heap, si el árbol no es vacío devuelve  un par con el menor 
-- elemento y un pairing heap sin éste elemento, o Nothing en otro caso.
--
-- input: PHeaps
-- output: PHepas | Nothing

delMin :: Ord a => PHeaps a -> Maybe (a, PHeaps a)
delMin Emp = Nothing
delMin (Root x hs) = Just (x, concatHeaps hs)
