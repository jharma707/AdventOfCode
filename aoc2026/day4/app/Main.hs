module Main (main) where

import Data.List
import Data.List.Split
import Debug.Trace

allEqual :: String -> Bool
allEqual [] = True
allEqual (_:[]) = True
allEqual (x1:x2:xs) = x1 == x2 && allEqual (x2:xs)

prefixFit :: String -> Int -> Bool
prefixFit barcode l = all (allEqual . filter (/='?')) $ transpose $ chunksOf l barcode

minInstrs :: String -> Maybe Int
minInstrs barcode = find (prefixFit barcode) [1.. length barcode]

main :: IO ()
main = do
  content <- readFile "input.txt"
  print $ minInstrs $ filter (/='\n') content
