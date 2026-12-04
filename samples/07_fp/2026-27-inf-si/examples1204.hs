import qualified Data.Map as Map

data Node valt = Node (Maybe valt) [(Char,Node valt)]
    deriving (Show)
data Tree valt = Empty | Tree {root::Node valt}
    deriving (Show)

test = Tree (Node Nothing [('t',Node Nothing [('o',Node (Just 7) [])])])

insert :: Tree valt -> String -> valt -> Tree valt
insert Empty key val = Tree (insertNode (Node Nothing []) key val)
insert (Tree root) key val = Tree (insertNode root key val)

insertNode :: Node valt -> String -> valt -> Node valt
insertNode (Node _ children) "" v = Node (Just v) children
insertNode (Node rv children) (x:xs) v =  Node rv $ replace (x,subtree) children
                        where child = case (lookup x children) of
                                           (Just c) -> c
                                           Nothing -> Node Nothing []
                              subtree = insertNode child xs v

replace :: Eq k => (k,v) -> [(k,v)] -> [(k,v)]
replace (k,v) [] = [(k,v)]
replace (k,v) ((hk,hv):xs) 
          | k == hk = (hk,v):xs
          | otherwise = (hk,hv):replace (k,v) xs

testAssoc = [("x",10),("y",20),("z",30)]