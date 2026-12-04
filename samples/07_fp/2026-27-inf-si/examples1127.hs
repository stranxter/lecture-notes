import Data.List

class Show a => Serializable a where
    valueOf :: a -> String -> String
    keys :: a -> [String]

data Student = Student {name::String, 
                        fn::Int,
                        major::String}
    deriving(Show, Read)


students = [Student {name="Ivan Petrov", fn=1000, major="Computer Science"},
            Student {name="Mariya Ivanova", fn=200, major="Informatics"}]

instance Serializable Student where
    valueOf (Student n _ _) "name" = n
    valueOf (Student _ f _) "fn" = show f
    valueOf (Student _ _ m) "major" = m
    keys _ = ["name","fn","major"]


toCSVLine :: Serializable a => a -> String
toCSVLine obj = intercalate "," $ map (valueOf obj) $ keys obj

toCSVHeader :: Serializable a => a -> String
toCSVHeader o = intercalate "," (keys o)

toCSVString :: Serializable a => [a] -> String
toCSVString list = intercalate "\n" $ toCSVHeader (head list) : (map toCSVLine list)

saveToFile :: Serializable a => String -> [a] -> IO ()
saveToFile path list = writeFile path $ toCSVString list


loadStudents :: String -> IO [Student]
loadStudents path = do
     line <- readFile path
     return $ read line

data Person = Person {pname::String, paddress::String}
    deriving(Show, Read)

people = [Person "Ivan Petrov" "Sofia", Person "Maria Ivanova" "Plovdid"]

instance Serializable Person where
    keys _ = ["name","address"]
    valueOf (Person n _) "name" = n
    valueOf (Person _ a) "address" = a


getInt :: IO Int
getInt = do
    x <- getLine
    return $ (read x :: Int)


test :: Int -> Int -> Int -> Int
test a b c = a + b + c
