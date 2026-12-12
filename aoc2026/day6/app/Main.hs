module Main (main) where

import Control.Monad
import Data.List
import Data.List.Split
-- import Debug.Trace

type Node = (Int, [Int])
type Graph = [Node]

addEdge :: Int -> Int -> Graph -> Graph
addEdge v w [] = [(v, [w])]
addEdge v w ((node,edges):ns)
  | v == node = (v, w:edges) : ns
  | otherwise = (node,edges) : addEdge v w ns

getNode :: Int -> Graph -> Node
getNode n ((node,edges):ns)
  | n == node = (node,edges)
  | otherwise = getNode n ns

addLinks :: Int -> [Int] -> Graph -> Graph
addLinks v ws g =
  let g1 = foldl (\acc w -> addEdge v w acc) g ws
   in foldl (\acc w -> addEdge w v acc) g1 ws

toGraph :: [String] -> Graph
toGraph = helper [] where
  helper g [] = g
  helper g (l:ls) =
    let [node, edgesWithComma] = splitOn "-" l
        edges = splitOn "," edgesWithComma
     in helper (addLinks (read node) (map read edges) g) ls

removeOuterLights :: Graph -> Graph
removeOuterLights [] = []
removeOuterLights g =
  let (g1, removed) = partition ((==4) . length . snd) g
   in map (\(node,edges) -> (node, edges \\ (map fst removed))) g1

middleLight :: Graph -> Int
middleLight ((node,_):[]) = node
middleLight g = middleLight $ removeOuterLights g

main :: IO ()
main = do
  content <- readFile "input.txt"
  print $ (getNode 2026) $ toGraph $ lines content
