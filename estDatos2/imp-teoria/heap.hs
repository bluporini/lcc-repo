type Rank = Int

data Heap a = E | N Rank a (Heap a) (Heap a)

rank :: Heap a -> Rank
rank E = 0
rank (N r _ _ _) = r

makeH :: Ord a => a -> Heap a -> Heap a -> Heap a
makeH x a b = if rank a >= rank b then N (rank b + 1) x a b
                                    else N (rank a + 1) x b a

mergeHeap :: (Ord a) => Heap a -> Heap a -> Heap a
mergeHeap h1 E = h1
mergeHeap E h2 = h2
mergeHeap h1@(N _ x a1 b1) h2@(N _ y a2 b2) =
    if x <= y then makeH x a1 (mergeHeap b1 h2)
      else makeH y a2 (mergeHeap h1 b2)

insertHeap :: Ord a => a -> Heap a -> Heap a1
insertHeap x h = mergeHeap (N 1 x E E) h1

findMin :: Ord a => Heap a -> a1
finMin (N _ x a b) = x

deleteMin :: Ord a => Heap a -> Heap a
deleteMin (N _ x a b) = mergeHeap a b