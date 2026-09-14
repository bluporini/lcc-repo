import GHC.Base (BCO)

data Color = R | B

data RBT a = E | T Color (RBT a) a (RBT a)

-- INV1: Ningún nodo rojo tiene hijos rojos.
-- INV2: Todos los caminos de la raíz a una hoja tienen el mismo
-- numero de nodos negros (altura negra).

memberRBT :: (Ord a) => a -> RBT a -> Bool
memberRBT a E = False
memberRBT a (T _ l b r)
  | a == b = True
  | a < b = memberRBT a l
  | a > b = memberRBT a r

-- Redefine las estructuras que tiene una violación de la forma B -> R -> R
-- Se usa en inserRBT para que no viole la restricción INV1
balance :: Color -> RBT a -> a -> RBT a -> RBT a
balance B (T R (T R a x b) y c) z d = T R (T B a x b) y (T B c z d)
balance B (T R a x (T R b y c)) z d = T R (T B a x b) y (T B c z d)
balance B a x (T R (T R b y c) z d) = T R (T B a x b) y (T B c z d)
balance B a x (T R b y (T R c z d)) = T R (T B a x b) y (T B c z d)
balance c l a r = T c l a r

-- insertRBT es O(lg n)
insertRBT :: (Ord a) => a -> RBT a -> RBT a
insertRBT x t = makeBlack (ins x t)
  where
    ins x E = T R E x E                  -- al agregar un nodo rojo no viola INV2
    ins x (T c l y r)
      | x < y = balance c (ins x l) y r  -- balance permite que insertRBT no viole INV1
      | x > y = balance c l y (ins x r)
      | otherwise = T c l y r
    makeBlack E = E
    makeBlack (T _ l x r) = T B l x r