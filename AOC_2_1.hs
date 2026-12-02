import Data.List (elemIndex)
import Data.Maybe (fromJust)

main :: IO ()
main = do
    file <- readFile "AOC_2.txt"
    print . solve $ file

solve :: String -> Int
solve = let distance a b = if a == b then 6 else (ix b - ix a) `mod` 6
            ix = fromJust . flip elemIndex "roygbv"
        in snd . foldl (\(last, sum) x -> (x, sum + distance last x)) ('r', 0)
