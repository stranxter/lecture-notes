data BTree a = Empty | Node a (BTree a) (BTree a)
    deriving (Show, Eq)

test1 = Node 10
          (Node 5 Empty Empty)
          (Node 15 (Node 12 Empty Empty) Empty)

test2 = Node 100
          (Node 50 Empty Empty)
          (Node 150 (Node 120 Empty Empty) (Node 200 Empty Empty))


instance Functor BTree where
    fmap :: (a->b) -> BTree a -> BTree b
    fmap _ Empty = Empty
    fmap f (Node x l r) = Node (f x) (fmap f l) (fmap f r)

instance Applicative BTree where
    pure x = let t = Node x t t in t
    Empty <*> _ = Empty
    _ <*> Empty = Empty
    Node f fl fr <*> Node x xl xr = Node (f x) (fl <*> xl) (fr <*> xr)

plus1 = (+) <$> (pure 1) <*> test1
sum = (+) <$> test1  <*> test2