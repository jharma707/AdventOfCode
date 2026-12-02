import Data.List
import Data.Function

frequency :: (Ord a) => [a] -> [(a, Int)]
frequency = map (liftA2 (,) head length) . group . sort

mostCommon :: Int -> [Int] -> [Int]
mostCommon k = map fst . take k . sortBy (on compare snd) . frequency

main :: IO ()
main = do
  contents <- readFile "input2.txt"
  let common = mostCommon 3 $ map read $ lines contents
   in print $ product common
