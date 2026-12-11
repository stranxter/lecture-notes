import qualified Data.Char as Char
import qualified Data.Map as Map

data Token = Number Int | 
             Operator Char | 
             OpenParen | 
             CloseParen |
             Variable String |
             If |
             Then |
             Else
             deriving (Show)

symbols = ['(',')','+','-','*','/']
whitespace = [' ', '\n', '\t', '\r']

symbol :: Char -> Bool
symbol c = elem c (symbols ++ whitespace)

lexer :: String -> [String]
lexer "" = []
lexer s
  |elem (head s) symbols = [head s] : (lexer $ tail s)
  |elem (head s) whitespace = lexer $ tail s
  |Char.isDigit (head s) || Char.isAlpha (head s) = token : lexer rest
  |otherwise = error ("Unknown symbol" ++ [head s])
                 where (token,rest) = break symbol s


tokenize :: String -> [Token]
tokenize s = map token lexs
    where lexs = lexer s

token :: String -> Token
token "+" = Operator '+'
token "-" = Operator '-'
token "*" = Operator '*'
token "/" = Operator '/'
token "(" = OpenParen
token ")" = CloseParen
token "if" = If
token "then" = Then
token "else" = Else
token s 
   |Char.isDigit(head s) = Number (read s)
   |Char.isAlpha(head s) = Variable s

data Expression = 
    Constant Int | 
    Op Expression Char Expression |
    Var String |
    Cond Expression Expression Expression
    deriving (Show)

parse :: [Token] -> (Expression,[Token])

{-
(12 + if (0+1) then 1 else (2+1))

     +
   /   \
 12    Cond
      /  |  \
     E   E   E 
-}

parse ((Number n):rest) = (Constant n,rest)
parse ((Variable id):rest) = (Var id,rest)
parse (If:rest) = (Cond cond thene elsee, rest''')
    where   (cond, Then:rest') = parse rest
            (thene, Else:rest'')= parse rest'
            (elsee, rest''') = parse rest''
parse (OpenParen:xs) = (Op left op right,rest')
       where (left,(Operator op):rest) = parse xs
             (right,CloseParen:rest') = parse rest

parseExpression :: String -> Expression
parseExpression s = tree
    where (tree,[]) = parse (tokenize s)

type Env = Map.Map String Int

eval :: Expression -> Env -> Int
eval (Constant n) _ = n
eval (Var id) e = Map.findWithDefault 0 id e
eval (Cond cond thene elsee) e = eval (if condv /= 0 then thene else elsee) e
            where condv = eval cond e
eval (Op left op right) e = (fn op) lval rval
              where lval = eval left e
                    rval = eval right e

fn :: Char -> (Int->Int->Int)
fn '+' = (+)
fn '-' = (-)
fn '*' = (*)
fn '/' = div

evalExpression :: String -> Env -> Int
evalExpression s e = eval tree e
       where tree = parseExpression s

variables :: Env = Map.fromList [("x",10),("y",20)]
