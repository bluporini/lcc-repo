-- =============
-- arbol binario
-- =============

data Bin a = Hoja | Nodo (Bin a) a (Bin a)

member :: (Eq a) => a -> Bin a -> Bool
member _ Hoja = False
member a (Nodo l b r) = (a == b) || member a l || member a r

memberBST :: (Ord a) => a -> Bin a -> Bool
memberBST a Hoja = False
memberBST a (Nodo l b r) =
  if a == b
    then True
    else
      if a < b
        then memberBST a l
        else memberBST a r

inorder :: Bin a -> [a]
inorder Hoja = []
inorder (Nodo l a r) = inorder l ++ [a] ++ inorder r

minimumBST :: Bin a -> a
minimumBST (Nodo Hoja a _) = a
minimumBST (Nodo l _ _) = minimumBST l

maximumBST :: Bin a -> a
maximumBST (Nodo _ a Hoja) = a
maximumBST (Nodo _ _ r) = maximumBST r

checkBST :: (Ord a) => Bin a -> Bool
checkBST Hoja = True
checkBST (Nodo Hoja _ Hoja) = True
checkBST (Nodo Hoja a r) =
  if (a < (minimumBST r))
    then checkBST r
    else False
checkBST (Nodo l a Hoja) =
  if ((maximumBST l) <= a)
    then checkBST l
    else False
checkBST (Nodo l a r) =
  if (((maximumBST l) <= a) && (a < (minimumBST r)))
    then ((checkBST l) && (checkBST r))
    else False

insertBST :: (Ord a) => a -> Bin a -> Bin a
insertBST a Hoja = Nodo Hoja a Hoja
insertBST a (Nodo l b r)
  | a <= b = Nodo (insertBST a l) b r
  | otherwise = Nodo l b (insertBST a r)

deleteBST :: (Ord a) => a -> Bin a -> Bin a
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

-- ==================
-- ejemplos de prueba
-- ==================

-- checkBTS = true
t0 :: Bin Int
t0 = Hoja

-- checkBTS = true
t1 :: Bin Int
t1 = Nodo Hoja 5 Hoja

-- checkBTS = true
t2 :: Bin Int
t2 =
  Nodo
    (Nodo Hoja 3 Hoja)
    5
    (Nodo Hoja 8 Hoja)

-- checkBTS = true
t3 :: Bin Int
t3 =
  Nodo
    ( Nodo
        (Nodo Hoja 1 Hoja)
        3
        (Nodo Hoja 4 Hoja)
    )
    5
    ( Nodo
        (Nodo Hoja 7 Hoja)
        8
        (Nodo Hoja 10 Hoja)
    )

-- checkBTS = false
t4 :: Bin Int
t4 =
  Nodo
    (Nodo Hoja 7 Hoja)
    5
    (Nodo Hoja 8 Hoja)

-- checkBTS = false
t5 :: Bin Int
t5 =
  Nodo
    ( Nodo
        (Nodo Hoja 1 Hoja)
        3
        (Nodo Hoja 6 Hoja)
    )
    5
    (Nodo Hoja 8 Hoja)

-- checkBTS = true
t6 :: Bin Int
t6 =
  Nodo
    ( Nodo
        (Nodo Hoja 1 Hoja)
        3
        Hoja
    )
    5
    Hoja

-- checkBTS = true
t7 :: Bin Int
t7 =
  Nodo
    Hoja
    1
    ( Nodo
        Hoja
        3
        (Nodo Hoja 5 Hoja)
    )