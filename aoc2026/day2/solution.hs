import Data.List
import Data.Function

data Color = Red | Orange | Yellow | Green | Blue | Violet
  deriving (Show, Eq, Enum, Ord)

toColor :: Char -> Color
toColor 'r' = Red
toColor 'o' = Orange
toColor 'y' = Yellow
toColor 'g' = Green
toColor 'b' = Blue
toColor 'v' = Violet
toColor _ = error "unreachable"

pairs :: [a] -> [(a, a)]
pairs xs = zip xs (tail xs)

sortColors :: [Color] -> [Color]
sortColors program =
  let (reds, others) = partition (==Red) program
  in reds ++ (reverse $ sort $ others)

distance :: [Color] -> Int
distance = sum . map calcDist . pairs . (Red:) . sortColors where
  calcDist (from, to)
    | from < to = (fromEnum to) - (fromEnum from)
    | otherwise = 6 - (fromEnum from) + (fromEnum to)

main :: IO ()
main = do
  content <- readFile "input1.txt"
  print $ distance $ map toColor $ filter (/='\n') content
