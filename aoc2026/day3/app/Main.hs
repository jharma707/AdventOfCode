module Main (main) where

import qualified Data.Vector as V
import Data.Maybe
import Data.List
import Debug.Trace

type Row  = V.Vector Char
type Grid = V.Vector Row

boolToInt :: Bool -> Int
boolToInt False = 0
boolToInt True  = 1

findPoints :: (Char -> Bool) -> Grid -> [(Int, Int)]
findPoints p grid = helper 0 0 where
  helper x y
    | x == V.length grid      = []
    | y >= (rowLength x grid) = helper (x + 1) 0
    | p (grid V.! x V.! y)    = (x, y) : (helper x (y + 1))
    | otherwise               = helper x (y + 1)
  rowLength y = V.length . (V.! y)

checkSquares :: Grid -> [(Int, Int)] -> Int
checkSquares _ []     = 0
checkSquares _ (_:[]) = 0
checkSquares forest ((x1, y1):(x2, y2):ps) =
  let xDist  = x2 - x1
      yDist  = y2 - y1
      maybeE1 = forest V.!? (x1 + yDist) >>= (V.!? (y1 - xDist))
      maybeE2 = forest V.!? (x2 + yDist) >>= (V.!? (y2 - xDist))
      maybeIsSquare = (&&) <$> ((=='#') <$> maybeE1) <*> ((=='#') <$> maybeE2)
  in boolToInt (fromMaybe False maybeIsSquare) + checkSquares forest ((x1, y1):ps)

countSquares :: Grid -> Int
countSquares forest =
  let treePositions = findPoints (=='#') forest
   in sum $ checkSquares forest <$> (tails treePositions)

main :: IO ()
main = do
  content <- readFile "input.txt"
  print $ countSquares (V.fromList $ map V.fromList $ lines content) `div` 2
