
addem :: String -> IO String

addem s = return $ s ++ "!"

addemtohead = getLine >>= return . take 1  >>= return . (++"!")
addemtohead2 = getLine >>= return . (:[]) .head  >>= return . (++"!")

addemtoheadandprint = getLine >>= return . (:[]) .head  >>= return . (++"!") >>= putStrLn


msum [] = 0
msum (x:xs) = x + msum xs

data Vector2D a = Vector2D a a
    deriving (Eq,Show)

lv = [Vector2D 0 0, Vector2D 1 1, Vector2D 1 3]

instance Num a => Num (Vector2D a) where
    (+) (Vector2D x y) (Vector2D u w ) = Vector2D (x+u) (y+w)
    (*) (Vector2D x y) (Vector2D u w ) = Vector2D (x*u) (y*w)
    (-) (Vector2D x y) (Vector2D u w ) = Vector2D (x-u) (y-w)
    negate (Vector2D x y) = Vector2D (-x) (-y)
    abs (Vector2D x y) = Vector2D (abs x) (abs y)
    fromInteger i = Vector2D (fromInteger i) (fromInteger i)
    signum (Vector2D x y) = (Vector2D (signum x) (signum y))

